From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Mon, 15 May 2023 14:53:14 +0000
Message-ID: <231548.rc1193960782@nixpkgs.nixlore.dev>
In-Reply-To: <231548.patch.938bca634ea5@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.patch.938bca634ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1193960782
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hickle/default.nix b/pkgs/development/python-modules/hickle/default.nix
> @@ -33,6 +33,12 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "hickle" ];
>  
> +  disabledTestPaths = [
> +    # test_scalar_compression broken in 5.0.2 with recent NumPy
> +    # see https://github.com/telegraphic/hickle/issues/174
> +    "hickle/tests/test_hickle.py"

Probably we don't want to disable this whole file, but since this unbreaks the package I can also make a separate PR to address this.
