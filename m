From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpich: 3.2.2 -> 3.4.1
Date: Sun, 31 Jan 2021 17:15:37 +0000
Message-ID: <111453.rc567455916@nixpkgs.nixlore.dev>
In-Reply-To: <111453.rc567433513@nixpkgs.nixlore.dev>
References: <111453@nixpkgs.nixlore.dev> <111453.rc567433513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111453#discussion_r567455916
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -1,24 +1,50 @@
> -{ lib, stdenv, fetchurl, perl, gfortran
> -,  openssh, hwloc
> +{ stdenv, lib, fetchurl, perl, gfortran
> +,  openssh, hwloc, autoconf, automake, libtool
> +# device options are ch3 or ch4

I agree that an assert can be useful. For example for the backend option it is, since it would otherwise fail quietly (or not fail properly at all). Here I think we can we leave the check to configure, which will fail quite early.
