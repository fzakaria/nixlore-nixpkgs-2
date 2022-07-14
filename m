From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lua-packages: fix eval failure when cross-compiling
Date: Thu, 14 Jul 2022 17:54:56 +0000
Message-ID: <181302.rc921429320@nixpkgs.nixlore.dev>
In-Reply-To: <181302.rc921421244@nixpkgs.nixlore.dev>
References: <181302@nixpkgs.nixlore.dev> <181302.rc921421244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181302#discussion_r921429320
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnustep/make/gsmakeDerivation.nix b/pkgs/desktops/gnustep/make/gsmakeDerivation.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, make, makeWrapper, which }:
> -{ buildInputs ? [], ...} @ args:
> +{ nativeBuildInputs ? [], ...} @ args:
>  stdenv.mkDerivation (args // {
> -  buildInputs = [ makeWrapper make which ] ++ buildInputs;
> +  nativeBuildInputs = [ makeWrapper make which ] ++ nativeBuildInputs;

the input arguments have `, ... } @ args` and mkDerivation has `(args // {` so no need to add it separately
