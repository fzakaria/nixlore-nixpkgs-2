From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Thu, 13 Apr 2023 12:56:32 +0000
Message-ID: <201027.c1506919715@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1506919715
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've got `mkFlutterApp` working. It's not longer in charge of configuring the build environment or supplying general build dependencies - this was re-implemented in the wrapper earlier. It also no longer fetches artifacts or includes them in hash calculations.
> 
> Can anyone confirm the yubioath-flutter vendor hash on x64? I get `sha256-JQY4Uv0K3OFaiJy2k31TUTKk62PubjWdzGo9TukYVkE=`.

I'm getting the same hash here (rebased your commits on `nixos-unstable` for more cache hits):
```
installPhase completed in 39 seconds
error: hash mismatch in fixed-output derivation '/nix/store/60fabmib9wgy40n6k58y4hsfdf8hplby-yubioath-flutter-6.1.0-deps-flutter-v3.7.11-x86_64-linux.tar.gz.drv':
         specified: sha256-Upe0cEDG02RJD50Ht9VNMwkelsJHX8zOuJZssAhMuMY=
            got:    sha256-JQY4Uv0K3OFaiJy2k31TUTKk62PubjWdzGo9TukYVkE=
error: 1 dependencies of derivation '/nix/store/k72xnxbw7d0vygawl97dx97s2bfsb0pp-yubioath-flutter-6.1.0.drv' failed to build
```
