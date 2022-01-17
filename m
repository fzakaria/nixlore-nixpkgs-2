From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pdm: init at 1.12.6
Date: Mon, 17 Jan 2022 14:35:15 +0000
Message-ID: <155371.rc786062354@nixpkgs.nixlore.dev>
In-Reply-To: <155371.r854476267@nixpkgs.nixlore.dev>
References: <155371@nixpkgs.nixlore.dev> <155371.r854476267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155371#discussion_r786062354
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pep517/default.nix b/pkgs/development/python-modules/pep517/default.nix
> @@ -41,9 +42,18 @@ buildPythonPackage rec {
> [...]
> -    rm tests/test_meta.py # wants to run pip
>    '';
>  
> +  disabledTests = [
> +    # these import setuptools, which for some reason cannot be found
> +    "test_issue_104"
> +    "test_setup_py"
> +    # skip these instead of removing test_meta.py

...because they want to run pip?
