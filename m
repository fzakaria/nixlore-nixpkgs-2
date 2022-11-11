From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run `nixosTests` on darwin
Date: Fri, 11 Nov 2022 15:39:23 +0000
Message-ID: <193336.rc1020331254@nixpkgs.nixlore.dev>
In-Reply-To: <193336.patch.dc2894234859@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev> <193336.patch.dc2894234859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336#discussion_r1020331254
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -139,16 +139,35 @@ with pkgs;
> [...]
> +        # Linux VM, but all VM hosting happens on darwin.
> +        let linuxSystem = "${stdenv.buildPlatform.parsed.cpu.name}-linux";
> +        in {
> +          hostPkgs = pkgs;
> +          pkgs = import ../.. { inherit config overlays; system = linuxSystem; };
> +          system = linuxSystem;
> +        }
> +      else throw "Don't know how to configure NixOS for VM host ${stdenv.buildPlatform.system} and/or VM guest ${stdenv.hostPlatform.system} built on ${stdenv.buildPlatform.system}";

This logic is useful in other places, so it should be factored or moved to a common location, such as the nixos/lib/testing/pkgs.nix module.
