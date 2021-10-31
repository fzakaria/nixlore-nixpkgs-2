From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sun, 31 Oct 2021 13:29:29 +0000
Message-ID: <142153.rc739811493@nixpkgs.nixlore.dev>
In-Reply-To: <142153.patch.a997abfb2843@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.patch.a997abfb2843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r739811493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/default.nix b/pkgs/servers/mail/mailman/default.nix
> @@ -1,23 +1,43 @@
> [...]
>  
>    propagatedBuildInputs = [
> -    alembic aiosmtpd click dnspython falcon flufl_bounce flufl_i18n flufl_lock
> +    aiosmtpd click dnspython falcon flufl_bounce flufl_i18n flufl_lock
>      importlib-resources lazr_config passlib requests zope_configuration
>      zope_component authheaders gunicorn
> +    # have to get alembic from the override otherwise we'll get the propagated sqlalchemy from it
> +    pythonOverride.pkgs.sqlalchemy pythonOverride.pkgs.alembic

pythonOverride should be used for everything to prevent hard to debug errors.
