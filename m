From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: init
Date: Sat, 15 Jul 2023 09:57:54 +0000
Message-ID: <243550.rc1264371039@nixpkgs.nixlore.dev>
In-Reply-To: <243550.patch.18010665ca0c@nixpkgs.nixlore.dev>
References: <243550@nixpkgs.nixlore.dev> <243550.patch.18010665ca0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243550#discussion_r1264371039
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -0,0 +1,63 @@
> [...]
> +        DynamicUser = true;
> +        StateDirectory = "matrix-sliding-sync";
> +        WorkingDirectory = "/var/lib/matrix-sliding-sync";
> +        Environment = [
> +          "SYNCV3_SERVER=${config.services.matrix-synapse.settings.public_baseurl}"
> +          "SYNCV3_DB=postgresql:///matrix-sliding-sync?host=/run/postgresql"
> +          "SYNCV3_BINDADDR=${cfg.listenAddress}:${toString cfg.port}"
> +        ];

This makes it overwriting specific environment variables much more annoying than it needs to.
Instead, this should just be RFC42 passed to `systemd.services.matrix-sliding-sync.environment`.
