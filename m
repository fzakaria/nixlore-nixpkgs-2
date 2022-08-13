From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gemstash: init module
Date: Sat, 13 Aug 2022 14:33:16 +0000
Message-ID: <186076.rc945154883@nixpkgs.nixlore.dev>
In-Reply-To: <186076.patch.70073985ae85@nixpkgs.nixlore.dev>
References: <186076@nixpkgs.nixlore.dev> <186076.patch.70073985ae85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186076#discussion_r945154883
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/gemstash.nix b/nixos/modules/services/development/gemstash.nix
> @@ -0,0 +1,158 @@
> [...]
> +        groups.gemstash = { };
> +      };
> +
> +      systemd.services.gemstash = {
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network.target" ];
> +        serviceConfig = {
> +          ExecStartPre = if cfg.basePath != null

`mkIf` would be better than `if`/`else` here... but generally you shouldn't do this.  Use `StateDirectory` or `systemd.tmpfiles`.

See [this](https://github.com/NixOS/nixpkgs/pull/178154) PR for an example of how to effectively use `StateDirectory`, which is the best solution to provisioning your directory here.
