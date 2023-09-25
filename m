From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-postgresql-netfields: run tests & update
Date: Mon, 25 Sep 2023 19:56:15 +0000
Message-ID: <257312.rc1336329478@nixpkgs.nixlore.dev>
In-Reply-To: <257312.patch.a14188437829@nixpkgs.nixlore.dev>
References: <257312@nixpkgs.nixlore.dev> <257312.patch.a14188437829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257312#discussion_r1336329478
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-postgresql-netfields/default.nix b/pkgs/development/python-modules/django-postgresql-netfields/default.nix
> @@ -30,23 +32,19 @@ buildPythonPackage rec {
> [...]
> -  #   "netfields"
> -  # ];
> +  postgresqlTestUserOptions = "LOGIN SUPERUSER";
> +  checkPhase = ''
> +    runHook preCheck
> +    python manage.py test
> +    runHook postCheck
> +  '';

I'd imagine pytestCheckHook and pytest-django could replace this.

You the might then need

```
env.DJANGO_SETTINGS_MODULE = "testsettings";
