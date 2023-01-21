From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml: Migrate to integrated assembler for Darwin
Date: Sat, 21 Jan 2023 18:42:25 +0000
Message-ID: <197367.rc1083321832@nixpkgs.nixlore.dev>
In-Reply-To: <197367.rc1083314314@nixpkgs.nixlore.dev>
References: <197367@nixpkgs.nixlore.dev> <197367.rc1083314314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197367#discussion_r1083321832
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
> @@ -95,7 +95,7 @@ stdenv.mkDerivation (args // {
>    preConfigure = optionalString (lib.versionOlder version "4.04") ''
>      CAT=$(type -tp cat)
>      sed -e "s@/bin/cat@$CAT@" -i config/auto-aux/sharpbang
> -  '' + optionalString (stdenv.isDarwin && lib.versionOlder version "4.13") ''
> +  '' + optionalString (stdenv.isDarwin) ''

Oops already merged
