From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: 2612 -> 2612.1
Date: Sun, 13 Dec 2026 10:24:45 +0000
Message-ID: <601748.rc4903536433@nixpkgs.nixlore.dev>
In-Reply-To: <601748.rc4903487026@nixpkgs.nixlore.dev>
References: <601748@nixpkgs.nixlore.dev> <601748.rc4903487026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601748#discussion_r4903536433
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

It will just silently skip instead of wasting compute and failing weekly.

If an arm builder is added I will know since I follow the repo, but AFAIK it is not currently planned. Darwin-only packages have the same problem.

Then we just need to remove that line to let it queue the package again.

This package is in the gaming team list so manually updating it should be fine for now, and a team member with commit bit can merge it when they have time to do so.
