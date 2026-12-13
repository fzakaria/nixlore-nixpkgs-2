From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: 2612 -> 2612.1
Date: Sun, 13 Dec 2026 10:10:20 +0000
Message-ID: <601748.rc4903487026@nixpkgs.nixlore.dev>
In-Reply-To: <601748.patch.e2dbbd254a92@nixpkgs.nixlore.dev>
References: <601748@nixpkgs.nixlore.dev> <601748.patch.e2dbbd254a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601748#discussion_r4903487026
X-GitHub-Login: andre4ik3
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

Hmm but hypothetically if the bot in the future adds an arm builder, this would fail? What's the problem with it failing quietly as it does now?
