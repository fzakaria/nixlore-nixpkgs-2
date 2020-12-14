From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Mon, 14 Dec 2020 20:06:27 +0000
Message-ID: <106696.rc542723107@nixpkgs.nixlore.dev>
In-Reply-To: <106696.rc542534323@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev> <106696.rc542534323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#discussion_r542723107
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -102,94 +103,136 @@ buildPythonPackage rec {
> [...]
> +    airflow version
> +    airflow initdb
> +    airflow db reset -y
>    '';
> +  pytestFlagsArray = [
> +    # Subset of tests
> +    "tests/core/"
> +    "--durations=20"

It's mostly a testing (as in me testing the derivation before it makes it to nixpkgs): It shows the durations of the 20 slowest tests (i.e. for disabling slow tests). I'm OK taking it out, but it also doesn't hurt to leave it in, it won't fail anything & can be useful if people want to make ``apache-airflow`` build faster in future.
