From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpenWebRX: init, nixos/openwebrx
Date: Wed, 10 Nov 2021 12:45:16 +0000
Message-ID: <145257.rc746551852@nixpkgs.nixlore.dev>
In-Reply-To: <145257.patch.f1020d20fa13@nixpkgs.nixlore.dev>
References: <145257@nixpkgs.nixlore.dev> <145257.patch.f1020d20fa13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145257#discussion_r746551852
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/openwebrx.nix b/nixos/modules/services/web-apps/openwebrx.nix
> @@ -0,0 +1,55 @@
> [...]
> +    users = {
> +      users.${cfg.user} = {
> +        isSystemUser = true;
> +        group = cfg.group;
> +        home = "/var/lib/openwebrx";
> +      };
> +      groups.${cfg.group} = {};
> +    };

I would guess that this software can get away with using [DynamicUser](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#DynamicUser=) instead.

Simply remove the `user` and `group` options + definitions, then add `DynamicUser = true;` to `systemd.services.openwebrx.serviceConfig` and you should be good to go.
