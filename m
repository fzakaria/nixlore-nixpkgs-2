From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml: Migrate to integrated assembler for Darwin
Date: Sun, 23 Oct 2022 13:01:58 +0000
Message-ID: <197367.rc1002707171@nixpkgs.nixlore.dev>
In-Reply-To: <197367.patch.f8b18c100b9f@nixpkgs.nixlore.dev>
References: <197367@nixpkgs.nixlore.dev> <197367.patch.f8b18c100b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197367#discussion_r1002707171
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

I think a proper fix is find where AS is defined and update it at the root. My grep-ing skill didn't helped me to find where it was set. I tried `'AS='` (with many false positive) `AS =` `t AS` (for `export AS` but I should have cached something before)
