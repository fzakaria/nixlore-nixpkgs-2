From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sat, 04 Jun 2022 17:08:24 +0000
Message-ID: <175919.rc889595414@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc888843486@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc888843486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r889595414
X-GitHub-Login: SuperSandro2000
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

🤔 I think we could avoid this but it would require a patch and creating another python script. Since that is more maintenance work we can set the env for that one service.
