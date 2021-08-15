From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acl2: 8.3 -> 8.4, sbcl: backport ARM segfault fix
Date: Sun, 15 Aug 2021 11:07:44 +0000
Message-ID: <134081.rc689072169@nixpkgs.nixlore.dev>
In-Reply-To: <134081.patch.0964eae237bb@nixpkgs.nixlore.dev>
References: <134081@nixpkgs.nixlore.dev> <134081.patch.0964eae237bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134081#discussion_r689072169
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/common.nix b/pkgs/development/compilers/sbcl/common.nix
> @@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [texinfo];
>  
> +  patches = lib.optional (lib.versionAtLeast version "2.1.2") (fetchpatch {

Shouldn't there also be an upper bound for the version if the fix is already committed?
