From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Tue, 27 Jun 2023 12:11:19 +0000
Message-ID: <181484.rc1243632107@nixpkgs.nixlore.dev>
In-Reply-To: <181484.rc954952277@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.rc954952277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r1243632107
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/mlflow/default.nix b/nixos/modules/services/development/mlflow/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +          default = "sqlite:////var/lib/mlflow/mlruns.db";
> +          description = ''
> +            URI to which to persist experiment and run data.
> +
> +            Acceptable URIs are SQLAlchemy-compatible database connection
> +            strings (e.g. 'sqlite:///path/to/file.db') or local filesystem URIs
> +            (e.g. 'file:///absolute/path/to/directory'). Using a SQL-backed
> +            store is required for a number of features.

tbh, I don't know how to do that, the sqlalchemy documentation only gives examples using a password. But postgresql requires extra configuration and extra care around security while a sqlite database does not, which is why I'd much rather recommend a sqlite database. Also note that this is just copy-pasted from the output of `mlflow server --help` so I guess it's an upstream recommendation.
