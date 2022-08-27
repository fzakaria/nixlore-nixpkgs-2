From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Sat, 27 Aug 2022 09:11:59 +0000
Message-ID: <181484.rc956559767@nixpkgs.nixlore.dev>
In-Reply-To: <181484.rc954850095@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.rc954850095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r956559767
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
> @@ -74,10 +75,17 @@ buildPythonPackage rec {
>      "mlflow"
>    ];
>  
> +  # Some mlflow subcommands like `mlflow server` run the gunicorn binary which
> +  # in turn attempts to find the mlflow package again. Gunicorn does not have
> +  # mlflow in its closure and won't find it unless we expose it here.
> +  makeWrapperArgs = ''--prefix PYTHONPATH ":" "$PYTHONPATH"'';

> also not when you use `python3.withPackages`?

Yes, without this `makeWrapperArgs`, it results in `ModuleNotFoundError: No module named 'mlflow'`.
