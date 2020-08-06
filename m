From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `iris` mesa driver segfaults
Date: Thu, 06 Aug 2020 03:52:17 +0000
Message-ID: <94444.c669667527@nixpkgs.nixlore.dev>
In-Reply-To: <94444@nixpkgs.nixlore.dev>
References: <94444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94444#issuecomment-669667527
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

Following https://nixos.wiki/wiki/Intel_Graphics and having a config that looks like this:
```nix
  config = {
    environment.variables = {
      MESA_LOADER_DRIVER_OVERRIDE = "iris";
    };
    hardware.opengl.package = (pkgs.mesa.override {
      galliumDrivers = [ "nouveau" "virgl" "swrast" "iris" ];
    }).drivers;
  };
```
Then `nixos-rebuild switch -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/0c34580.tar.gz`

This seems not to fix the issue for me. Any ideas?

Additionally, building against master does not change matters.
