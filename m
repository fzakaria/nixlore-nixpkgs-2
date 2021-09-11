From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: 0.0.52 -> 1.0.0
Date: Sat, 11 Sep 2021 15:16:41 +0000
Message-ID: <136976.rc706624971@nixpkgs.nixlore.dev>
In-Reply-To: <136976.rc706610364@nixpkgs.nixlore.dev>
References: <136976@nixpkgs.nixlore.dev> <136976.rc706610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136976#discussion_r706624971
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -1,18 +1,18 @@
> [...]
> -}:
> +{ lib, python3, fetchpatch, writeText }:
>  
>  let
>    inherit (python3.pkgs) buildPythonApplication fetchPypi;
> -in
> -buildPythonApplication rec {
> +  setuppy = writeText "setup.py" ''

The `buildPythonApplication` requires a `setup.py` to work. It has been removed in the upstream repository in favor of `setup.cfg`. This wrapper read the config from `setup.cfg` to make it compatible with `buildPythonApplication`.
