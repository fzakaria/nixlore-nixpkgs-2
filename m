From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Thu, 01 Sep 2022 20:03:16 +0000
Message-ID: <169797.rc961055006@nixpkgs.nixlore.dev>
In-Reply-To: <169797.patch.58e74f16fd94@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.patch.58e74f16fd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961055006
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,398 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = [
> +        "network.target"
> +        "redis.service"
> +        "postgresql.service"
> +      ];
> +      environment = environment // {
> +        CELERY_WORKER_RUNNING = "1";

Why this?
