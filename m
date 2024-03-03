From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add ctags support for NixOS options
Date: Sun, 03 Mar 2024 21:56:08 +0000
Message-ID: <252091.rc1510408005@nixpkgs.nixlore.dev>
In-Reply-To: <252091.patch.c370743fc5e5@nixpkgs.nixlore.dev>
References: <252091@nixpkgs.nixlore.dev> <252091.patch.c370743fc5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252091#discussion_r1510408005
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/ctags.nix b/nixos/lib/ctags.nix
> @@ -0,0 +1,28 @@
> +# Implementation of ctags(1) compatible tags file for NixOS options
> +{ lib, options }:
> +with lib;
> +let

I pretty strongly prefer the explicit style of `inherit (lib) [uses...]` over this implicit `with lib;`.

In this case, I think it's this:
```suggestion
let
  inherit (builtins) toString;
  inherit (lib) attrNames concatStringsSep foldl' lessThan sort;
```
