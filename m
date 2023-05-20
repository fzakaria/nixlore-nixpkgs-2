From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pympler: fix tests
Date: Sat, 20 May 2023 17:32:59 +0000
Message-ID: <233038.rc1199638812@nixpkgs.nixlore.dev>
In-Reply-To: <233038.patch.f07f108c7c0f@nixpkgs.nixlore.dev>
References: <233038@nixpkgs.nixlore.dev> <233038.patch.f07f108c7c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233038#discussion_r1199638812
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

```suggestion
      name = "python-3.11-compat.patch";
```
