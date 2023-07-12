From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Wed, 12 Jul 2023 11:24:23 +0000
Message-ID: <243050.rc1261037227@nixpkgs.nixlore.dev>
In-Reply-To: <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.patch.cbec672b38a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1261037227
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,203 @@
> [...]
> +        StateDirectoryMode = "0750";
> +      })
> +      (lib.mkIf (cfg.dataDir != "/var/lib/libretranslate") {
> +        ReadWritePaths = cfg.dataDir;
> +      })];
> +    };
> +
> +    services.nginx = lib.mkIf cfg.configureNginx {

I think this is out of scope of this module. The moment someone will want to configure, for example, https, or maybe proxy_cache, it easier to just do it manually. I'd add some examples to the documentation instead.
