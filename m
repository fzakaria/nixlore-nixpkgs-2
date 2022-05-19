From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.marshmallow: 3.13.0 -> 3.15.0
Date: Thu, 19 May 2022 06:17:48 +0000
Message-ID: <173429.rc876645866@nixpkgs.nixlore.dev>
In-Reply-To: <173429.rc876021833@nixpkgs.nixlore.dev>
References: <173429@nixpkgs.nixlore.dev> <173429.rc876021833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173429#discussion_r876645866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
> @@ -48,10 +49,15 @@ buildPythonPackage rec {
>      pyyaml
>    ];
>  
> +  disabledTests = [
> +    # Assertion issue with the decimal places
> +    "test_get_numeric_types_distance"

So I guess this diff hunk will be the ideal for 21.11: https://github.com/NixOS/nixpkgs/pull/173574
