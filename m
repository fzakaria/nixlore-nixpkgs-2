From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typesystem: fix on python3.8 and python3.9
Date: Mon, 08 Feb 2021 12:34:46 +0000
Message-ID: <107659.rc572011519@nixpkgs.nixlore.dev>
In-Reply-To: <107659.patch.29b15a506647@nixpkgs.nixlore.dev>
References: <107659@nixpkgs.nixlore.dev> <107659.patch.29b15a506647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107659#discussion_r572011519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typesystem/default.nix b/pkgs/development/python-modules/typesystem/default.nix
> @@ -30,7 +30,15 @@ buildPythonPackage rec {
> [...]
>  
> -  disabledTests = [ "test_to_json_schema_complex_regular_expression" ];
> +  disabledTests = [
> +    # https://github.com/encode/typesystem/issues/102. cosmetic issue where python3.8 changed
> +    # the default string formatting of regular expression flags which breaks test assertion
> +    "test_to_json_schema_complex_regular_expression"
> +  ];
> +  disabledTestFiles = [

That is finally in master 🎉
