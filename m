From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/podman: Fix AppArmor support
Date: Tue, 10 Nov 2026 05:28:37 +0000
Message-ID: <146969.rc4521450249@nixpkgs.nixlore.dev>
In-Reply-To: <146969.patch.edfb8a3c51d0@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev> <146969.patch.edfb8a3c51d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969#discussion_r4521450249
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -94,7 +94,8 @@ in
>  
>      extraPackages = mkOption {
>        type = with types; listOf package;
> -      default = [ ];
> +      default = [ ]

Prefer lib.optionals. It makes brackets explicit, less cognitive load for everybody, less magic.
