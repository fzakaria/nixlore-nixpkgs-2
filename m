From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub: init at 8.0.8
Date: Tue, 04 Jan 2022 00:32:38 +0000
Message-ID: <153388.rc777767312@nixpkgs.nixlore.dev>
In-Reply-To: <153388.patch.62741c1df92d@nixpkgs.nixlore.dev>
References: <153388@nixpkgs.nixlore.dev> <153388.patch.62741c1df92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153388#discussion_r777767312
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -151,141 +151,140 @@ in {
> [...]
> +            Group = "seafile";
> +            DynamicUser = true;
> +            RuntimeDirectory = "seahub";
> +            StateDirectory = "seafile";
> +            LogsDirectory = "seafile";
> +            ConfigurationDirectory = "seafile";
> +            ExecStart = ''
> +              ${pkgs.python3Packages.gunicorn}/bin/gunicorn seahub.wsgi:application \

```suggestion
              ${pkgs.seahub.python.pkgs.gunicorn}/bin/gunicorn seahub.wsgi:application \
```
otherwise multiple versions of the same package could end up in `$PYTHONPATH`
