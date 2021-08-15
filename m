From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acl2: 8.3 -> 8.4, sbcl: backport ARM segfault fix
Date: Sun, 15 Aug 2021 19:25:36 +0000
Message-ID: <134081.rc689132611@nixpkgs.nixlore.dev>
In-Reply-To: <134081.rc689008937@nixpkgs.nixlore.dev>
References: <134081@nixpkgs.nixlore.dev> <134081.rc689008937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134081#discussion_r689132611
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

I changed it so it's an attribute again. I also added a comment explaining how to override it. Now you can also override it at runtime using an environment variable, which is the upstream-sanctioned way of doing it anyway since the library is loaded with dlopen.
