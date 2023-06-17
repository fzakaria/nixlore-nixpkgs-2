From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: flatten at the top-level, use meta.platforms
Date: Sat, 17 Jun 2023 09:18:09 +0000
Message-ID: <238117.rc1233007982@nixpkgs.nixlore.dev>
In-Reply-To: <238117.rc1232873272@nixpkgs.nixlore.dev>
References: <238117@nixpkgs.nixlore.dev> <238117.rc1232873272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238117#discussion_r1233007982
X-GitHub-Login: ghost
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

This way of doing it is quite convoluted and it could done using `overrideAttrs` on a `mkDerivation` result for each VM and platform combination to produce the same `.drv`. The reason I did it like this was to use a per-VM attrset of platforms to set `meta.platforms` for each VM package, which makes all VMs available on all platforms except broken where not supported. I also did it this way so that `mkDerivation` is called as late as possible, rather than call it for a broken VM configuration and use `overrideAttrs` later in the same file.
