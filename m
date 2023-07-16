From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-option: update to nix 2.15
Date: Sun, 16 Jul 2023 15:38:19 +0000
Message-ID: <237442.rc1264703664@nixpkgs.nixlore.dev>
In-Reply-To: <237442.patch.38e917e4bf5f@nixpkgs.nixlore.dev>
References: <237442@nixpkgs.nixlore.dev> <237442.patch.38e917e4bf5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237442#discussion_r1264703664
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39482,7 +39482,7 @@ with pkgs;
>  
>    nix-melt = callPackage ../tools/nix/nix-melt { };
>  
> -  nixos-option = callPackage ../tools/nix/nixos-option { nix = nixVersions.nix_2_3; };
> +  nixos-option = callPackage ../tools/nix/nixos-option { };

@SuperSandro2000  I have a system that uses an overlay that sets `nix = prev.nixUnstable`, in which case this breaks (nixUnstable being version 2.16 at the moment).
Wouldn't it be better to set `nix = nixVersions.nix_2_15;` here instead of letting it pick up the default?
