From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Sat, 27 Aug 2022 11:37:46 +0000
Message-ID: <188306.rc956572580@nixpkgs.nixlore.dev>
In-Reply-To: <188306.patch.2fcdcc75bf22@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev> <188306.patch.2fcdcc75bf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#discussion_r956572580
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -58,24 +65,32 @@
> [...]
>  
>    # airflow bundles a web interface, which is built using webpack by an undocumented shell script in airflow's source tree.
>    # This replicates this shell script, fixing bugs in yarn.lock and package.json
> +  # To update yarn.lock and package.json:
> +  # cd pkgs/development/python-modules/apache-airflow
> +  # curl -O https://raw.githubusercontent.com/apache/airflow/$version/airflow/www/yarn.lock
> +  # curl -O https://raw.githubusercontent.com/apache/airflow/$version/airflow/www/package.json
> +  # yarn2nix > yarn.nix

Could this become a `passthru.updateScript`?
