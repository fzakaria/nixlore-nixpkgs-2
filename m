From: "stevana" <stevana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Tue, 15 Dec 2020 07:45:12 +0000
Message-ID: <105815.c745115376@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-745115376
X-GitHub-Login: stevana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennyandresen In case you wanna try going down that route, the following worked for me in another project and could probably be adopted for babashaka/clj-kondo:

```nix
{ sources ? import ./nix/sources.nix
, pkgs ? import sources.nixpkgs {}
}:
with pkgs;

let
  mvn2nix = import (fetchTarball https://github.com/fzakaria/mvn2nix/archive/master.tar.gz) {};
  mavenRepository =
    mvn2nix.buildMavenRepositoryFromLockFile { file = ./mvn2nix-lock.json; };
  inherit (import sources.gitignore {}) gitignoreSource;
in stdenv.mkDerivation rec {
  pname = "...";
  version = "latest";
  name = "${pname}-${version}";
  src = gitignoreSource ./.;

  buildInputs = [ clojure jdk11_headless graalvm11-ce ];

  buildPhase = ''
    export CLASSPATH=$(find ${mavenRepository} -name "*.jar" -printf ':%h/%f')
    export builddir=$TMP/classes
    mkdir -p $builddir

    echo "compiling lock fix workaround"
    javac java/src/lockfix/LockFix.java -cp $CLASSPATH -d $builddir

    echo "compiling clojure sources"
    # On Darwin `clj` tries to create some folder in the home directory...
    ${lib.optionalString stdenv.isDarwin ''
    export HOME=$TMP/home
    mkdir -p $HOME
    ''}
    clj -Scp src:$CLASSPATH:$builddir \
      -J-Djava.awt.headless=true \
      -J-Dclojure.compile.path=$builddir \
      -M -e "(compile (quote ${pname}.core))"

    echo "creating manifest file"
    echo "Main-Class: ${pname}.core" > manifest.txt
    echo "Class-Path: ." >> manifest.txt
    find ${mavenRepository} -name '*.jar' -printf '  %h/%f\n' >> manifest.txt
    cat manifest.txt

    echo "creating fat/uber jar"
    jar cvfm ${name}.jar manifest.txt -C $builddir .

    echo "compiling native image"
    native-image \
      -jar ${name}.jar \
      -H:Name=${pname} \
      ${lib.optionalString stdenv.isDarwin ''-H:-CheckToolchain''} \
      -H:+ReportExceptionStackTraces \
      -J-Dclojure.spec.skip-macros=true \
      -J-Dclojure.compiler.direct-linking=true \
      -J-Djava.awt.headless=true \
      -J-Dclojure.tools.logging.factory=clojure.tools.logging.impl/slf4j-factory \
      --initialize-at-build-time \
      --initialize-at-run-time=sun.font.SunFontManager \
      --initialize-at-run-time=sun.font.StrikeCache \
      --initialize-at-run-time=sun.font.SunLayoutEngine \
      --initialize-at-run-time=sun.font.FontManagerNativeLibrary \
      --initialize-at-run-time=sun.awt.X11GraphicsConfig \
      --initialize-at-run-time=javax.imageio.ImageTypeSpecifier \
      --initialize-at-run-time=sun.java2d.SurfaceData \
      --initialize-at-run-time='com.sun.imageio.plugins.jpeg.JPEG$JCS' \
      --initialize-at-run-time='sun.awt.dnd.SunDropTargetContextPeer$EventDispatcher' \
      --report-unsupported-elements-at-runtime \
      --allow-incomplete-classpath \
      --verbose \
      --no-fallback \
      --no-server
  '';

  installPhase = ''
    mkdir -p $out/bin
    install -Dm755 ${pname} $out/bin/${pname}
  '';
}
```

Before you build (and after any dependency change), you need to run:

```bash
clj -Spom
nix run -f https://github.com/fzakaria/mvn2nix/archive/master.tar.gz \
--command mvn2nix --repositories=https://repo1.maven.org/maven2/ https://repo.clojars.org > mvn2nix-lock.json
```

to pin the dependencies in nix.
