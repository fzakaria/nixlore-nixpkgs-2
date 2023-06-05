From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-airflow: 2.5.1 -> 2.6.0, remove from python3Packages
Date: Mon, 05 Jun 2023 11:41:52 +0000
Message-ID: <235081.rc1217949734@nixpkgs.nixlore.dev>
In-Reply-To: <235081.rc1217656831@nixpkgs.nixlore.dev>
References: <235081@nixpkgs.nixlore.dev> <235081.rc1217656831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235081#discussion_r1217949734
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-airflow/default.nix b/pkgs/servers/apache-airflow/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +in
> +# See note in ./python-package.nix for
> +# instructions on manually testing the web UI
> +with python.pkgs; (toPythonApplication apache-airflow).overrideAttrs (_:{
> +  # provide access to airflow's modified python package set
> +  # for the odd case where external scripts need to import
> +  # airflow modules, though *caveat emptor* because many of

python vs airflow.python is really the only difference when scoping those.
