From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 08:52:07 +0000
Message-ID: <169232.rc852775959@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852733732@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852733732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852775959
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -50,6 +54,10 @@ stdenv.mkDerivation rec {
>    sourceRoot = "CPP/7zip/Bundles/Alone2";
>  
>    makeFlags =
> +    [
> +      "CC=${stdenv.cc.targetPrefix}cc"

ok cool. well it looks like `CROSS_COMPILE` would be the 7zz maintainer's "preferred" way of adding this but it's much more nixpkgs standard to have it this way

Although as a note there are a handful of packages using `CROSS_COMPILE`

```
λ rg '"CC=\$\{stdenv\.cc\.targetPrefix\}cc"' | wc -l
111
λ rg '"CROSS_COMPILE=\$\{stdenv\.cc\.targetPrefix\}"' | wc -l
15
```
