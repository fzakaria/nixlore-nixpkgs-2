From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Tue, 07 Feb 2023 20:33:52 +0000
Message-ID: <215056.rc1099191754@nixpkgs.nixlore.dev>
In-Reply-To: <215056.patch.51d4fa881b70@nixpkgs.nixlore.dev>
References: <215056@nixpkgs.nixlore.dev> <215056.patch.51d4fa881b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215056#discussion_r1099191754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -8,13 +8,14 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    version = "6.4";
>    pname = "ncurses" + lib.optionalString (abiVersion == "5") "-abi5-compat";
>  
> -  src = fetchurl {
> +  src = let inherit (finalAttrs) version; in fetchurl {
>      url = "https://invisible-island.net/archives/ncurses/ncurses-${version}.tar.gz";

```suggestion
  src = fetchurl {
    url = "https://invisible-island.net/archives/ncurses/ncurses-${finalAttrs.version}.tar.gz";
```

I am feeling I get really nitty at this point but I would personally prefer this
