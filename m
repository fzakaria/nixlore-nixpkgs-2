From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acl2: 8.3 -> 8.4, sbcl: backport ARM segfault fix
Date: Sun, 15 Aug 2021 18:44:27 +0000
Message-ID: <134081.rc689127946@nixpkgs.nixlore.dev>
In-Reply-To: <134081.rc689072169@nixpkgs.nixlore.dev>
References: <134081@nixpkgs.nixlore.dev> <134081.rc689072169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134081#discussion_r689127946
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/common.nix b/pkgs/development/compilers/sbcl/common.nix
> @@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [texinfo];
>  
> +  patches = lib.optional (lib.versionAtLeast version "2.1.2") (fetchpatch {

The fix is already committed but not yet released as far as I can tell, so I don't know what version should be the upper bound - I could assume that the current version (2.1.7) is the last one which won't contain the commit, but who knows. I figured that it would be easy enough to add an upper bound when Nixpkgs starts including a version to which the patch doesn't apply anymore, since the build will fail.
