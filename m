From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pympler: fix tests
Date: Sat, 20 May 2023 20:53:11 +0000
Message-ID: <233038.rc1199659188@nixpkgs.nixlore.dev>
In-Reply-To: <233038.rc1199638812@nixpkgs.nixlore.dev>
References: <233038@nixpkgs.nixlore.dev> <233038.rc1199638812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233038#discussion_r1199659188
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pympler/default.nix b/pkgs/development/python-modules/pympler/default.nix
> @@ -13,14 +16,37 @@ buildPythonPackage rec {
>      sha256 = "993f1a3599ca3f4fcd7160c7545ad06310c9e12f70174ae7ae8d4e25f6c5d3fa";
>    };
>  
> +  patches = [
> +    # Fixes a TypeError on Python 3.11
> +    # (see https://github.com/pympler/pympler/issues/148)
> +    (fetchpatch {
> +      name = "${pname}-pull-149.patch";

It's helpful in the build logs, when looking at a package's tree of build dependencies and it's helpful for some introspective things - e.g. security scanners can detect patches named `CVE-XXXX-XXXX.patch` and infer that it's a fix for that issue.

There's probably no harm in adding a `pname` but I've never felt the need - not many people go browsing the store randomly.
