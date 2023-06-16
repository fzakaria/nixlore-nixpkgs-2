From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: flatten at the top-level, use meta.platforms
Date: Fri, 16 Jun 2023 23:21:48 +0000
Message-ID: <238117.rc1232873272@nixpkgs.nixlore.dev>
In-Reply-To: <238117.patch.db5c7e86fd0e@nixpkgs.nixlore.dev>
References: <238117@nixpkgs.nixlore.dev> <238117.patch.db5c7e86fd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238117#discussion_r1232873272
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
> @@ -103,84 +92,102 @@ let
> [...]
> -      "newspeak-cog-spur" = buildVM {
> -        platformDir = "linux64x64";
> -        vmName = "newspeak.cog.spur";
> +  newspeak-cog-spur = buildVM {
> +    vmName = "newspeak.cog.spur";
> +    platforms = {
> +      x86_64-linux = (final: prev: {
>          scriptName = "newspeak";

Instead of the platform itself being a function, is it enough for the `stdenv.mkDerivation` to take in the function, since that is what will be overridden. To put another way, can you share an example of how the current approach can facilitate overriding in a way that, say, `overrideAttrs` cannot?
