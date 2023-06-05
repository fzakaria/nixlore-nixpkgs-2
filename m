From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-airflow: 2.5.1 -> 2.6.0, remove from python3Packages
Date: Mon, 05 Jun 2023 07:19:44 +0000
Message-ID: <235081.rc1217633353@nixpkgs.nixlore.dev>
In-Reply-To: <235081.patch.08126bf31403@nixpkgs.nixlore.dev>
References: <235081@nixpkgs.nixlore.dev> <235081.patch.08126bf31403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235081#discussion_r1217633353
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-airflow/default.nix b/pkgs/servers/apache-airflow/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  python = python3.override {
> +    packageOverrides = pySelf: pySuper: {
> +      # flask-appbuilder doesn't work with sqlalchemy 2.x, flask-appbuilder 3.x
> +      # https://github.com/dpgaspar/Flask-AppBuilder/issues/2038
> +      flask-appbuilder = pySuper.flask-appbuilder.overridePythonAttrs (o: {
> +        meta.broken = false;
> +      });
> +      flask-sqlalchemy = pySuper.flask-sqlalchemy.overridePythonAttrs (o: {

Maybe add a comment as to why flask-sqlalchemy is being overridden specifically (due to the sqlalchemy dependency), even though it's pretty obvious I guess.
