From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Mon, 14 Dec 2020 16:43:53 +0000
Message-ID: <106696.rc542534323@nixpkgs.nixlore.dev>
In-Reply-To: <106696.patch.b63c13e73126@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev> <106696.patch.b63c13e73126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#discussion_r542534323
X-GitHub-Login: ingenieroariel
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

what is the durations parameter for? can we add a comment about why the number 20 was chosen?
