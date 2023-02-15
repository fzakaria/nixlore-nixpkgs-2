From: "Skallwar" <Skallwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Syncthing aarch64 cross compilation
Date: Wed, 15 Feb 2023 17:59:14 +0000
Message-ID: <216480.c1431782976@nixpkgs.nixlore.dev>
In-Reply-To: <216480@nixpkgs.nixlore.dev>
References: <216480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216480#issuecomment-1431782976
X-GitHub-Login: Skallwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the build.go script in not natively compiled so it just fails to run
I managed to hack something to get build.go compiled natively:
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

    vendorHash = "sha256-q63iaRxJRvPY0Np20O6JmdMEjSg/kxRneBfs8fRTwXk=";

    doCheck = false;

    BUILD_USER = "nix";
    BUILD_HOST = "nix";

    buildPhase = ''
      runHook preBuild
      echo ${builtins.currentSystem}
      env GOOS=linux GOARCH=amd64 CGO_ENABLED=0 go build build.go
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

      depsBuildBuild = [ syncthing_build_go ];

      buildPhase = ''
        runHook preBuild
        syncthing_build_go -no-upgrade -version v${version} build ${target}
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
build.go runs now but I now get errors on other binaries:
```
Notice: Next generation GUI will not be built; see --with-next-gen-gui.
runPrint: go generate github.com/syncthing/syncthing/lib/api/auto github.com/syncthing/syncthing/cmd/strelaypoolsrv/auto
fork/exec /build/go-build3771794306/b001/exe/genassets: exec format error
lib/api/auto/doc.go:7: running "go": exit status 1
fork/exec /build/go-build602013295/b001/exe/genassets: exec format error
cmd/strelaypoolsrv/auto/doc.go:7: running "go": exit status 1
exit status 1
```
