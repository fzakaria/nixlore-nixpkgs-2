From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sunflow renderer
Date: Sun, 03 Sep 2023 00:41:20 +0000
Message-ID: <252784.c1703974339@nixpkgs.nixlore.dev>
In-Reply-To: <252784@nixpkgs.nixlore.dev>
References: <252784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252784#issuecomment-1703974339
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made a working derivation, but I don't really have the time to polish it up.
If anyone wants to continue, here it is:

```nix
{ lib
, stdenv
, fetchFromGitHub
, ant
, jdk8
, makeWrapper
, wrapGAppsHook
}:

stdenv.mkDerivation {
  pname = "sunflow";
  version = "0.07.3-dev";

  src = fetchFromGitHub {
    owner = "fpsunflower";
    repo = "sunflow";
    rev = "15fa9c6cc6729934181bb877e67f1d1c13679f89";
    hash = "sha256-cdqMF2KJPNyhGqBhJ0iGG/05+OeCuDIcI+9cFrT7BuU=";
  };

  postPatch = ''
    substituteInPlace build.xml --replace \
        'name="sunflow.jdk.level" value="5"' \
        'name="sunflow.jdk.level" value="8"'
  '';

  nativeBuildInputs = [
    ant
    jdk8
    makeWrapper
    wrapGAppsHook
  ];

  buildPhase = ''
    runHook preBuild
    ant jars
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    install -Dm644 release/*.jar -t $out/share/java

    makeWrapper ${jdk8}/bin/java $out/bin/sunflow \
        --add-flags "-cp $out/share/java/janino.jar" \
        --add-flags "-jar $out/share/java/sunflow.jar" \

    runHook postInstall
  '';

  meta = {
    description = "An open source rendering system for photo-realistic image synthesis";
    homepage = "https://github.com/fpsunflower/sunflow";
    license = lib.licenses.mit;
    mainProgram = "sunflow";
    maintainers = with lib.maintainers; [ /**/ ];
    sourceProvenance = with lib.sourceTypes; [
      fromSource
      binaryBytecode # bundled janino.jar
    ];
  };
}
```
