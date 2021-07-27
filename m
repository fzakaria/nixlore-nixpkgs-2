From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Tue, 27 Jul 2021 16:55:53 +0000
Message-ID: <131255.rc677634533@nixpkgs.nixlore.dev>
In-Reply-To: <131255.rc676862297@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev> <131255.rc676862297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#discussion_r677634533
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
> @@ -0,0 +1,282 @@
> [...]
> +  configFile = pkgs.writeText "nitter.conf" ''
> +    ${generators.toINI {} {
> +      Server = cfg.server;
> +      Cache = cfg.cache;
> +      Config = cfg.config;
> +      Preferences = cfg.preferences;
> +    }}
> +    ${cfg.extraConfig}

rfc 42 recommends to fully replace extraConfig by settings.
