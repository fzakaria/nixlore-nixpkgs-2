From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lua-packages: fix eval failure when cross-compiling
Date: Thu, 14 Jul 2022 17:44:57 +0000
Message-ID: <181302.rc921421244@nixpkgs.nixlore.dev>
In-Reply-To: <181302.patch.6a249036fb7d@nixpkgs.nixlore.dev>
References: <181302@nixpkgs.nixlore.dev> <181302.patch.6a249036fb7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181302#discussion_r921421244
X-GitHub-Login: Mindavi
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

No need to support buildInputs here?
