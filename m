From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Tue, 06 Oct 2020 14:06:20 +0000
Message-ID: <95225.rc500311475@nixpkgs.nixlore.dev>
In-Reply-To: <95225.patch.5debc5776042@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev> <95225.patch.5debc5776042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#discussion_r500311475
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/combined.nix b/pkgs/tools/graphics/mangohud/combined.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, pkgs, lib
> +, libXNVCtrl
> +}:
> +let
> +  mangohud_64 = pkgs.callPackage ./default.nix { libXNVCtrl = libXNVCtrl; };
> +  mangohud_32 = pkgs.pkgsi686Linux.callPackage ./default.nix { libXNVCtrl = libXNVCtrl; };

```suggestion
  mangohud_64 = pkgs.callPackage ./default.nix { inherit libXNVCtrl; };
  mangohud_32 = pkgs.pkgsi686Linux.callPackage ./default.nix { inherit libXNVCtrl; };
```
