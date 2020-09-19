From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avy: 2017.10.16 -> cav19
Date: Sat, 19 Sep 2020 20:53:05 +0000
Message-ID: <98239.rc491526369@nixpkgs.nixlore.dev>
In-Reply-To: <98239.patch.40722346b81d@nixpkgs.nixlore.dev>
References: <98239@nixpkgs.nixlore.dev> <98239.patch.40722346b81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98239#discussion_r491526369
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/avy/default.nix b/pkgs/applications/science/logic/avy/default.nix
> @@ -1,13 +1,13 @@
>  { stdenv, fetchgit, cmake, zlib, boost }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>    pname = "avy";
> -  version = "2017.10.16";
> +  version = "cav19";

The version must start with a decimal digit, this will be interpreted as having package name "avy-cav19":

    nix-repl> builtins.parseDrvName "avy-cav19"
    { name = "avy-cav19"; version = ""; }

I would suggest continuing with the date based format and put cav19 as a comment, i.e., something like

    version = "2020-mm-dd"; # Date of the "cav19" tag.
