From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: 2612 -> 2612.1
Date: Sun, 13 Dec 2026 11:10:07 +0000
Message-ID: <601748.rc4903694378@nixpkgs.nixlore.dev>
In-Reply-To: <601748.rc4903487026@nixpkgs.nixlore.dev>
References: <601748@nixpkgs.nixlore.dev> <601748.rc4903487026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601748#discussion_r4903694378
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -99,13 +99,15 @@ let
>  in
>  llvmPackages.stdenv.mkDerivation (finalAttrs: {
>    pname = "fex";
> -  version = "2612";
> +  version = "2612.1";
>  
> +  # The update bot builds on x86_64-linux, where this package is unavailable
> +  # nixpkgs-update: no auto update

Yes, we use an external tool since adding to lib.teams would get us a ton of noise for ~1300 packages: https://nixkeeper.com/?team=Gaming

https://github.com/user-attachments/assets/532ccf0c-7563-40f2-94e4-d5dae705af7e

This is what we see: outdated status, its open PR, open issues, hydra build failures (if there is any, none right now) and update failure.

I started this PR because I received an outdated notification. :)
