From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Fri, 26 May 2023 14:10:54 +0000
Message-ID: <231548.rc1206847038@nixpkgs.nixlore.dev>
In-Reply-To: <231548.rc1206735744@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.rc1206735744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1206847038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hickle/default.nix b/pkgs/development/python-modules/hickle/default.nix
> @@ -28,11 +30,20 @@ buildPythonPackage rec {
> [...]
>    ];
>  
>    pythonImportsCheck = [ "hickle" ];
>  
> +  disabledTests = [
> +    # broken in 5.0.2 with recent NumPy
> +    # see https://github.com/telegraphic/hickle/issues/174
> +    "test_scalar_compression"

Yes, nixpkgs-review and oborg are always merging the branch into master
