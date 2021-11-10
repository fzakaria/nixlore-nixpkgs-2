From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpenWebRX: init, nixos/openwebrx
Date: Wed, 10 Nov 2021 12:47:01 +0000
Message-ID: <145257.rc746553210@nixpkgs.nixlore.dev>
In-Reply-To: <145257.patch.f1020d20fa13@nixpkgs.nixlore.dev>
References: <145257@nixpkgs.nixlore.dev> <145257.patch.f1020d20fa13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145257#discussion_r746553210
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/openwebrx.nix b/nixos/modules/services/web-apps/openwebrx.nix
> @@ -0,0 +1,55 @@
> [...]
> +        Groups = cfg.group;
> +        WorkingDirectory = config.users.users.${cfg.user}.home;
> +      };
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d ${config.users.users.${cfg.user}.home} 0755 ${cfg.user} ${cfg.group} -"
> +    ];

```suggestion
    systemd.services.openwebrx.serviceConfig.StateDirectory = "openwebrx";
```

[StateDirectory](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=) is superior to `systemd.tmpfiles.rules` for a number of reasons.
