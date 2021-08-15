From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acl2: 8.3 -> 8.4, sbcl: backport ARM segfault fix
Date: Sun, 15 Aug 2021 01:36:43 +0000
Message-ID: <134081.rc689013985@nixpkgs.nixlore.dev>
In-Reply-To: <134081.rc689008937@nixpkgs.nixlore.dev>
References: <134081@nixpkgs.nixlore.dev> <134081.rc689008937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134081#discussion_r689013985
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/acl2/default.nix b/pkgs/development/interpreters/acl2/default.nix
> @@ -1,50 +1,46 @@
> -{ lib, stdenv, callPackage, fetchFromGitHub, writeShellScriptBin, substituteAll
> +{ lib, stdenv, callPackage, fetchFromGitHub, runCommandLocal, makeWrapper, substituteAll
>  , sbcl, bash, which, perl, nettools
> -, openssl, glucose, minisat, abc-verifier, z3, python2
> +, openssl, glucose, minisat, abc-verifier, stp, z3, python
> +, libipasir ? callPackage ./libipasirglucose4 { }

I'm not sure if this is worth creating a global scoped package for - it's a one-time source code dump that doesn't have any kind of release process, repository, web page, or anything. Nothing in nixpkgs uses it except ACL2, and I guess nothing probably will in the future either... Even ACL2 might replace it with some other more up-to-date IPASIR implementation (I just chose this one because it's mentioned in the docs as an example, though it's 4 years old). Are you sure I should add this library to global scope?
