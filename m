From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: 0.0.52 -> 1.0.0
Date: Sat, 11 Sep 2021 12:58:47 +0000
Message-ID: <136976.rc706610364@nixpkgs.nixlore.dev>
In-Reply-To: <136976.patch.b301d61802f7@nixpkgs.nixlore.dev>
References: <136976@nixpkgs.nixlore.dev> <136976.patch.b301d61802f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136976#discussion_r706610364
X-GitHub-Login: jtojnar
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

What is the purpose of this? Would be nice to add a comment to the code.
