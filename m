From: "Farid Zakaria" <fmzakari@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jruby: Have it build from source
Date: Thu, 18 Mar 2021 16:29:54 +0000
Message-ID: <116758.patch.739df9658847@nixpkgs.nixlore.dev>
In-Reply-To: <116758@nixpkgs.nixlore.dev>
References: <116758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758/commits/739df96588477957099c66c3a0f1395a6fe8453f
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the JRuby derivation such that it builds from source rather than
downloading the release binaries.

Update pkgs/development/interpreters/jruby/default.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../interpreters/jruby/default.nix            | 158 ++++++++++++------
 1 file changed, 103 insertions(+), 55 deletions(-)

diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
index be1a1a15c84e..7a0a3e5983bb 100644
--- a/pkgs/development/interpreters/jruby/default.nix
+++ b/pkgs/development/interpreters/jruby/default.nix
@@ -1,67 +1,115 @@
-{ lib, stdenv, callPackage, fetchurl, makeWrapper, jre }:
+{ lib, stdenv, callPackage, fetchFromGitHub, makeWrapper, jre, maven, ant, jrubyVersion ? "9.2.16.0" }:
 
 let
-# The version number here is whatever is reported by the RUBY_VERSION string
-rubyVersion = callPackage ../ruby/ruby-version.nix {} "2" "5" "7" "";
-jruby = stdenv.mkDerivation rec {
-  pname = "jruby";
+  # The version number here is whatever is reported by the RUBY_VERSION string
+  rubyVersion = callPackage ../ruby/ruby-version.nix { } "2" "5" "7" "";
+  jruby-src = fetchFromGitHub {
+    owner = "jruby";
+    repo = "jruby";
+    rev = jrubyVersion;
+    sha256 = "14zs1xr9rb7ydna7kfr2xvsvgwpm8lr5ngmb8dqgdv1hq687h6wz";
+  };
+  # Nixpkgs works by disallowing Internet access in order to enforce
+  # reproducibility. One way around that however is if your build is already
+  # binary reproducible, which you can toggle by specifying outputHash.
+  # We create a maven repository (~/.m2) for use in the build further down.
+  maven-repository = stdenv.mkDerivation {
+    name = "jruby-maven-repository";
+    buildInputs = [ jre maven ];
 
-  version = "9.2.16.0";
+    src = jruby-src;
+    buildPhase = ''
+      mkdir $out
+      mvn -Pdist -Dmaven.repo.local=$out -Dmaven.wagon.rto=5000
+    '';
+    # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
+    installPhase = ''
+      find $out -type f -name '*.lastUpdated' -delete
+      find $out -type f -name resolver-status.properties -delete
+      find $out -type f -name _remote.repositories -delete
 
-  src = fetchurl {
-    url = "https://s3.amazonaws.com/jruby.org/downloads/${version}/jruby-bin-${version}.tar.gz";
-    sha256 = "sha256-WuJ/FJ9z8/6k80NZy7dzwl2dmH5yte3snouTlXmX6zA=";
-  };
+      # This check here is placed because I had trouble with find actually deleting the
+      # desired files. Originally, I had used finds `-or` command to chain the above
+      # but it was failing to perform the desired action. This is a little sanity check.
+      lines=$(find $out -type f \
+        -name '*.lastUpdated' -or \
+        -name resolver-status.properties -or \
+        -name _remote.repositories | wc -l)
+      if [ $lines -ne 0 ]; then
+        echo "Failed to delete files that cause output hash to change"
+        exit 1
+      fi
+    '';
+    # don't do any fixup
+    dontFixup = true;
 
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-     mkdir -pv $out/docs
-     mv * $out
-     rm $out/bin/*.{bat,dll,exe,sh}
-     mv $out/COPYING $out/LICENSE* $out/docs
-
-     for i in $out/bin/jruby{,.bash}; do
-       wrapProgram $i \
-         --set JAVA_HOME ${jre.home}
-     done
-
-     ln -s $out/bin/jruby $out/bin/ruby
-
-     # Bundler tries to create this directory
-     mkdir -pv $out/${passthru.gemPath}
-     mkdir -p $out/nix-support
-     cat > $out/nix-support/setup-hook <<EOF
-       addGemPath() {
-         addToSearchPath GEM_PATH \$1/${passthru.gemPath}
-       }
-
-       addEnvHooks "$hostOffset" addGemPath
-     EOF
-  '';
-
-  postFixup = ''
-    PATH=$out/bin:$PATH patchShebangs $out/bin
-  '';
-
-  passthru = rec {
-    rubyEngine = "jruby";
-    gemPath = "lib/${rubyEngine}/gems/${rubyVersion.libDir}";
-    libPath = "lib/${rubyEngine}/${rubyVersion.libDir}";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = "0fl18x9ax0aqgzzgx06frgwclpx7di5apmy7mzdv6x2x1wmlw90y";
   };
+  jruby = stdenv.mkDerivation rec {
+    pname = "jruby";
+
+    version = jrubyVersion;
+
+    src = jruby-src;
+
+    buildInputs = [ makeWrapper maven ant jre ];
+
+    buildPhase = ''
+      echo "Using repository ${maven-repository}"
+      # We make sure to avoid installation since the maven repository is read-only now
+      mvn -Dmaven.install.skip=true -Pdist --offline -Dmaven.repo.local=${maven-repository}
+      mkdir ./dist
+      tar -xzvf ./maven/jruby-dist/target/jruby-dist-*-bin.tar.gz --strip-components=1 -C ./dist
+      cd ./dist
+    '';
+
+    installPhase = ''
+      mkdir -pv $out/docs
+      mv * $out
+      rm $out/bin/*.{bat,dll,exe,sh}
+      mv $out/COPYING $out/LICENSE* $out/docs
+
+      for i in $out/bin/jruby{,.bash}; do
+        wrapProgram $i \
+          --set JAVA_HOME ${jre.home}
+      done
 
-  meta = with lib; {
-    description = "Ruby interpreter written in Java";
-    homepage = "http://jruby.org/";
-    license = with licenses; [ cpl10 gpl2 lgpl21 ];
-    platforms = platforms.unix;
-    maintainers = [ maintainers.fzakaria ];
+      ln -s $out/bin/jruby $out/bin/ruby
+
+      # Bundler tries to create this directory
+      mkdir -pv $out/${passthru.gemPath}
+      mkdir -p $out/nix-support
+      cat > $out/nix-support/setup-hook <<EOF
+        addGemPath() {
+          addToSearchPath GEM_PATH \$1/${passthru.gemPath}
+        }
+
+        addEnvHooks "$hostOffset" addGemPath
+      EOF
+    '';
+
+    postFixup = ''
+      PATH=$out/bin:$PATH patchShebangs $out/bin
+    '';
+
+    passthru = rec {
+      rubyEngine = "jruby";
+      gemPath = "lib/${rubyEngine}/gems/${rubyVersion.libDir}";
+      libPath = "lib/${rubyEngine}/${rubyVersion.libDir}";
+    };
+
+    meta = with lib; {
+      description = "Ruby interpreter written in Java";
+      homepage = "http://jruby.org/";
+      license = with licenses; [ cpl10 gpl2 lgpl21 ];
+      platforms = platforms.unix;
+      maintainers = [ maintainers.fzakaria ];
+    };
   };
-};
 in jruby.overrideAttrs (oldAttrs: {
   passthru = oldAttrs.passthru // {
-    devEnv = callPackage ../ruby/dev.nix {
-      ruby = jruby;
-    };
+    devEnv = callPackage ../ruby/dev.nix { ruby = jruby; };
   };
 })
