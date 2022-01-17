From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pdm: init at 1.12.6
Date: Mon, 17 Jan 2022 14:52:00 +0000
Message-ID: <155371.rc786076214@nixpkgs.nixlore.dev>
In-Reply-To: <155371.rc786061839@nixpkgs.nixlore.dev>
References: <155371@nixpkgs.nixlore.dev> <155371.rc786061839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155371#discussion_r786076214
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pep517/default.nix b/pkgs/development/python-modules/pep517/default.nix
> @@ -41,9 +42,18 @@ buildPythonPackage rec {
>  
>    preCheck = ''
>      rm pytest.ini # wants flake8
> -    rm tests/test_meta.py # wants to run pip
>    '';
>  
> +  disabledTests = [
> +    # these import setuptools, which for some reason cannot be found

That didn't seem to prevent hitting the network to download `setuptools`. I should clarify the comment to indicate that it's not strictly about importing `setuptools`.
