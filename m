From: "Skallwar" <Skallwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Syncthing aarch64 cross compilation
Date: Wed, 15 Feb 2023 22:00:35 +0000
Message-ID: <216480.c1432099232@nixpkgs.nixlore.dev>
In-Reply-To: <216480@nixpkgs.nixlore.dev>
References: <216480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216480#issuecomment-1432099232
X-GitHub-Login: Skallwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to compile something. But now I'm not sure how to test it. I was planning on using deploy-rs to deploy a full system where syncthing would be part of. It's hardcoded to my specific case but if someone has an idea on how to make it more generic I could give it a try. Anyways here it goes:
```
{ buildGoModule, stdenv, lib, procps, fetchFromGitHub, nixosTests, pkgs }:

let
  syncthing_build_go = pkgs.buildGoModule rec {
    pname = "syncthing_build_go";
    version = "1.23.1";

    src = fetchFromGitHub {
      owner = "syncthing";
      repo = "syncthing";
      rev = "v${version}";
      hash = "sha256-Jbg56Nn+5ZjIv1KZrThkqWY+P13MglLE78E6jc0rbY0=";
    };

    patches = [ ./0001-Don-t-run-generate.patch ];

    vendorHash = "sha256-q63iaRxJRvPY0Np20O6JmdMEjSg/kxRneBfs8fRTwXk=";

    doCheck = false;

    BUILD_USER = "nix";
    BUILD_HOST = "nix";

    buildPhase = ''
      runHook preBuild
      echo ${builtins.currentSystem}
      export GOOS=linux
      export GOARCH=amd64
      export CGO_ENABLED=0
      go build build.go
      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall
      install -Dm755 build $out/bin/syncthing_build_go
      runHook postInstall
    '';

    meta = with lib; {
      homepage = "https://syncthing.net/";
      description = "Open Source Continuous File Synchronization";
      changelog = "https://github.com/syncthing/syncthing/releases/tag/v${version}";
      license = licenses.mpl20;
      maintainers = with maintainers; [ joko peterhoeg andrew-d ];
      mainProgram = target;
      platforms = platforms.unix;
    };
  };
  common = { stname, target, postInstall ? "" }:
    buildGoModule rec {
      pname = stname;
      version = "1.23.1";

      src = fetchFromGitHub {
        owner = "syncthing";
        repo = "syncthing";
        rev = "v${version}";
        hash = "sha256-Jbg56Nn+5ZjIv1KZrThkqWY+P13MglLE78E6jc0rbY0=";
      };

      vendorHash = "sha256-q63iaRxJRvPY0Np20O6JmdMEjSg/kxRneBfs8fRTwXk=";

      doCheck = false;

      BUILD_USER = "nix";
      BUILD_HOST = "nix";
      BUILDDEBUG = "true";

      depsBuildBuild = [ syncthing_build_go ];

      buildPhase = ''
        runHook preBuild
        env CGO_ENABLED=0 GOARCH=amd64 GOOS=linux go generate github.com/syncthing/syncthing/lib/api/auto github.com/syncthing/syncthing/cmd/strelaypoolsrv/auto
        env CGO_ENABLED=0 syncthing_build_go -no-upgrade -version v${version} build ${target}
        runHook postBuild
      '';

      installPhase = ''
        runHook preInstall
        install -Dm755 ${target} $out/bin/${target}
        runHook postInstall
      '';

      inherit postInstall;

      passthru.tests = {
        inherit (nixosTests) syncthing syncthing-init syncthing-relay;
      };

      meta = with lib; {
        homepage = "https://syncthing.net/";
        description = "Open Source Continuous File Synchronization";
        changelog = "https://github.com/syncthing/syncthing/releases/tag/v${version}";
        license = licenses.mpl20;
        maintainers = with maintainers; [ joko peterhoeg andrew-d ];
        mainProgram = target;
        platforms = platforms.unix;
      };
    };
 ```
 The trick is to build the build.go separately and making sure it is compiled for the host (GOOS=linux and GOARCH=amd64). I also had to patch it in order to not run go generate at runtime since it created a binary for aarch64 while it was run during build... Here is the patch:
 ```
 From 65aca0d729123aac59ccfb71716e7d8e9235a541 Mon Sep 17 00:00:00 2001
From: Esteban Blanc <estblcsk@gmail.com>
Date: Wed, 15 Feb 2023 22:13:47 +0100
Subject: [PATCH] Don't run generate

---
 build.go | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/build.go b/build.go
index 14b9e18e6..893496af3 100644
--- a/build.go
+++ b/build.go
@@ -817,7 +817,7 @@ func listFiles(dir string) []string {

 func rebuildAssets() {
 	os.Setenv("SOURCE_DATE_EPOCH", fmt.Sprint(buildStamp()))
-	runPrint(goCmd, "generate", "github.com/syncthing/syncthing/lib/api/auto", "github.com/syncthing/syncthing/cmd/strelaypoolsrv/auto")
+	// runPrint(goCmd, "generate", "github.com/syncthing/syncthing/lib/api/auto", "github.com/syncthing/syncthing/cmd/strelaypoolsrv/auto")
 }

 func lazyRebuildAssets() {
--
2.38.1
```
Notice how I know run this command before calling the compiled build.go: ` env CGO_ENABLED=0 GOARCH=amd64 GOOS=linux go generate github.com/syncthing/syncthing/lib/api/auto github.com/syncthing/syncthing/cmd/strelaypoolsrv/auto`
