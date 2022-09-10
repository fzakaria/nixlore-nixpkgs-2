From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Sat, 10 Sep 2022 19:05:49 +0000
Message-ID: <190682.rc967691601@nixpkgs.nixlore.dev>
In-Reply-To: <190682.rc967686394@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.rc967686394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r967691601
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,107 @@
> +{ lib, fetchFromGitHub, stdenv, autoreconfHook, pkg-config, bison, libiconv
> +, pcreSupport ? true, pcre, gcryptSupport ? true, libgcrypt, erqSupport ? "erq"
> +, compatModeSupport ? false, filenameSpacesSupport ? false, ipv6Support ? false
> +, mccpSupport ? false, zlib, mysqlSupport ? false, libmysqlclient
> +, postgresSupport ? false, postgresql, sqliteSupport ? false, sqlite
> +, jsonSupport ? false, json_c, xmlSupport ? false, libxml2
> +, deprecatedSupport ? true, tlsSupport ? false, openssl, pythonSupport ? false
> +, python39, pythonSupportVersion ? python39 }:

There was an upstream regression in 3.10 that caused me some trouble when I first started this derivation, but that was months ago and I reported the bug upstream and it was fixed. I will swap this out for python310 and do some testing to make sure it's working as intended.

In the spirit of your other feedback I'll drop the `pythonSupportVersion` and just use python310 implicitly.
