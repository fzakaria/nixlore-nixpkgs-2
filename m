From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 04 May 2022 16:07:17 +0000
Message-ID: <119942.rc865016993@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc864988474@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc864988474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r865016993
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -1,17 +1,18 @@
> [...]
>  , fetchurl
>  , nixos
>  , testers
>  , hello
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

That is what `overrideAttrs` takes, `stdenv.mkDerivation` is the ground floor so there are no `previousAttrs`.
