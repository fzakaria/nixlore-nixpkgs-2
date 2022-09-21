From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Wed, 21 Sep 2022 00:54:15 +0000
Message-ID: <189807.rc975923679@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.7c7a98c22093@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.7c7a98c22093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r975923679
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
> @@ -0,0 +1,108 @@
> [...]
> +    users.users = mkIf (cfg.user == "uptimekuma") {
> +      uptimekuma = {
> +        isSystemUser = true;
> +        group = cfg.group;
> +      };
> +    };
> +
> +    users.groups = mkIf (cfg.group == "uptimekuma") { uptimekuma = { }; };

Maybe `uptime-kuma` data is pretty small and we don't need a configurable user, group, or data directory? If not then we could take advantage of [DynamicUser](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#DynamicUser=) as recommended by [RFC 052](https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md). Additionally we could then drop the usage of `systemd.tmpfiles`, which isn't the greatest for provisioning state directories...
