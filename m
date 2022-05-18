From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 18 May 2022 14:27:44 +0000
Message-ID: <162484.rc875969815@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r875969815
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +        };
> +    };
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.keter = keterConfig.keter;
> +    systemd.services.keter-load-bundle = keterConfig.load-keter-bundle;

If you're reading `config.nix` it's unclear that it's two systemd services, please inline that here or move the `systemd.services.*` part to `config.nix` too
