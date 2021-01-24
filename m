From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 24 Jan 2021 21:41:09 +0000
Message-ID: <109561.rc563368225@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r563368225
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,171 @@
> [...]
> +        Restart = "on-failure";
> +      };
> +    };
> +    systemd.services.matrix-dendrite-key-generator =
> +      lib.mkIf (cfg.generatePrivateKey || cfg.generateTls ) {
> +        description = "Dendrite Matrix homeserver - Key Generator";
> +        wantedBy = [ "matrix-dendrite.service" ];
> +        requiredBy = [ "matrix-dendrite.service" ];

Nit: `requiredBy` implies `wantedBy`, so you can remove the `wantedBy`
