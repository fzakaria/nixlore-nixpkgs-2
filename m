From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: init at 4.2.0
Date: Wed, 02 Dec 2020 09:26:29 +0000
Message-ID: <104735.rc534015600@nixpkgs.nixlore.dev>
In-Reply-To: <104735@nixpkgs.nixlore.dev>
References: <104735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104735#discussion_r534015600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -516,7 +516,7 @@ let
>      stdenv.mkDerivation {
>        name = "node-shell-${name}-${version}";
>  
> -      buildInputs = [ python nodejs ] ++ stdenv.lib.optional (stdenv.isLinux) util-linux ++ buildInputs;
> +      buildInputs = [ python nodejs ] ++ stdenv.lib.optional (stdenv.isLinux) utillinux ++ buildInputs;

Why is the script doing this? utillinux is an alias which fails the pipeline. I fixed that and amended it to get this through before we have another merge conflict.
