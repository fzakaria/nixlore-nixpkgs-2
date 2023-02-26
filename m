From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.readchar: run tests on Darwin
Date: Sun, 26 Feb 2023 11:03:46 +0000
Message-ID: <217970.rc1118064233@nixpkgs.nixlore.dev>
In-Reply-To: <217970.rc1118004966@nixpkgs.nixlore.dev>
References: <217970@nixpkgs.nixlore.dev> <217970.rc1118004966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217970#discussion_r1118064233
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readchar/default.nix b/pkgs/development/python-modules/readchar/default.nix
> @@ -26,11 +23,12 @@ buildPythonPackage rec {
>    postPatch = ''
>      substituteInPlace setup.cfg \
>        --replace "--cov=readchar" ""
> +    # run Linux tests on Darwin as well
> +    substituteInPlace tests/linux/conftest.py \
> +      --replace 'sys.platform.startswith("linux")' 'sys.platform.startswith(("darwin", "linux"))'

Maybe add the reference as a comment as well.
