From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pykdl: fix build with latest SIP
Date: Mon, 23 Nov 2020 07:57:04 +0000
Message-ID: <104647.rc528518918@nixpkgs.nixlore.dev>
In-Reply-To: <104647.patch.053c8d85f0a8@nixpkgs.nixlore.dev>
References: <104647@nixpkgs.nixlore.dev> <104647.patch.053c8d85f0a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104647#discussion_r528518918
X-GitHub-Login: SuperSandro2000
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

```suggestion
    # Fix build with SIP 4.19.23+. Can be removed with version 1.4.1.
```
Not strictly required but I always think it is nice to have.
