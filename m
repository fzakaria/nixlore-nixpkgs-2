From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 12:31:47 +0000
Message-ID: <175919.rc888899707@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc888843486@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc888843486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888899707
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,216 @@
> [...]
> +      healthchecks-sendreports = {
> +        description = "Healthchecks Reporting Service";
> +        wantedBy = [ "healthchecks.target" ];
> +        after = [ "healthchecks.service" ];
> +
> +        environment = {
> +          PYTHONPATH = pkg.pythonPath;
> +        };

You are right, it wasn't required for most of the services. But it is required for the healthchecks service as that one isn't simply run from the wrapper. We start gunicorn, which loads our WSGI service as a python module and therefore needs to find it in PYTHONPATH. using `pkg.pythonPath` for gunicorns `--pythonpath` flag should work in theory but does not in practice, presumably because the path gets to long. (systemd complained about a bad unit file)
