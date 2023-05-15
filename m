From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Mon, 15 May 2023 15:55:24 +0000
Message-ID: <231548.rc1194039923@nixpkgs.nixlore.dev>
In-Reply-To: <231548.rc1193960782@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.rc1193960782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1194039923
X-GitHub-Login: evilmav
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

My mistake, didn't realize I can exclude individual tests. This is fixed now =)
