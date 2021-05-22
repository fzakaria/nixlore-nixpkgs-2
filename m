From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Extend writeShellScript and friends
Date: Sat, 22 May 2021 21:11:02 +0000
Message-ID: <123608.rc637451163@nixpkgs.nixlore.dev>
In-Reply-To: <123608.patch.2a4612165b71@nixpkgs.nixlore.dev>
References: <123608@nixpkgs.nixlore.dev> <123608.patch.2a4612165b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123608#discussion_r637451163
X-GitHub-Login: rycee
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

I believe you'll want `runtimeShell` here as well:
```suggestion
      ${runtimeShell} -n $out
```
