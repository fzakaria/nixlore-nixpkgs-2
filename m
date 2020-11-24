From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pykdl: fix build with latest SIP
Date: Tue, 24 Nov 2020 02:11:50 +0000
Message-ID: <104647.rc529138838@nixpkgs.nixlore.dev>
In-Reply-To: <104647.rc528518918@nixpkgs.nixlore.dev>
References: <104647@nixpkgs.nixlore.dev> <104647.rc528518918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104647#discussion_r529138838
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykdl/default.nix b/pkgs/development/python-modules/pykdl/default.nix
> @@ -1,9 +1,19 @@
> [...]
> +{ lib, stdenv, toPythonModule, fetchpatch, cmake, orocos-kdl, python, sip }:
>  
>  toPythonModule (stdenv.mkDerivation {
>    pname = "pykdl";
>    inherit (orocos-kdl) version src;
>  
> +  patches = [
> +    # Fix build with SIP 4.19.23+

There's no indication that they plan to backport this to the 1.4 branch. I guess we can assume it will be part of 1.5.
