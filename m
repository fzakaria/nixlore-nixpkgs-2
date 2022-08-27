From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Sat, 27 Aug 2022 08:51:52 +0000
Message-ID: <181484.rc956557971@nixpkgs.nixlore.dev>
In-Reply-To: <181484.rc954952277@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.rc954952277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r956557971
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

Postgres is supported, as are any other SQL engines supported by SQLAlchemy so it's kind of implied by referring to SQLAlchemy. I chose SQLite as default because it requires no extra services running and no configuration for authentication etc... I could mention Postgres explicitly if you want.
