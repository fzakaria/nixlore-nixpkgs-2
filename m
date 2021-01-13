From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 13 Jan 2021 15:54:05 +0000
Message-ID: <108562.rc556631163@nixpkgs.nixlore.dev>
In-Reply-To: <108562.r567362263@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.r567362263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r556631163
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/mk-octave-derivation.nix b/pkgs/development/interpreters/octave/mk-octave-derivation.nix
> @@ -0,0 +1,73 @@
> [...]
> +, meta ? {}
> +
> +, passthru ? {}
> +
> +, ... } @ attrs:
> +
> +let
> +  self = stdenv.mkDerivation {

a neater way is to build up a new set of arguments `args` from the defaults and those that are passed in and then pass `args` to `stdenv.mkDerivation`. https://github.com/NixOS/nixpkgs/blob/9e2880e5fa0cda607ad670cde12dc93735d2f97a/pkgs/development/libraries/qt-5/mkDerivation.nix#L10
