From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pympler: fix tests
Date: Sat, 20 May 2023 18:06:53 +0000
Message-ID: <233038.rc1199642312@nixpkgs.nixlore.dev>
In-Reply-To: <233038.rc1199638812@nixpkgs.nixlore.dev>
References: <233038@nixpkgs.nixlore.dev> <233038.rc1199638812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233038#discussion_r1199642312
X-GitHub-Login: rhendric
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

Hmm, okay. Is there a reason we don't prefix patch names with pname? Seems like the only purpose of giving them names is to be informative to anyone browsing the store; and without the context of the pname isn't `python-3.11-compat.patch` still pretty unhelpful?
