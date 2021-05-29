From: "colinxs" <colinxs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Extend writeShellScript and friends
Date: Sat, 29 May 2021 02:45:16 +0000
Message-ID: <123608.rc641878682@nixpkgs.nixlore.dev>
In-Reply-To: <123608.rc637451163@nixpkgs.nixlore.dev>
References: <123608@nixpkgs.nixlore.dev> <123608.rc637451163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123608#discussion_r641878682
X-GitHub-Login: colinxs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -1,5 +1,31 @@
> -{ lib, stdenv, stdenvNoCC, lndir, runtimeShell }:
> +{ lib, stdenv, stdenvNoCC, lndir, runtimeShell, zsh, dash, bash}:
>  
> +let
> +  runtime = { 
> +    preamble = "#!${runtimeShell}";
> +    checkPhase = ''
> +      ${stdenv.shell} -n $out

yup! That's what I get for writing this in 5 minutes ha.
