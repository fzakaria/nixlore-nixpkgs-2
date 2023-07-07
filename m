From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Fri, 07 Jul 2023 08:59:38 +0000
Message-ID: <242026.rc1255499407@nixpkgs.nixlore.dev>
In-Reply-To: <242026.patch.ca8f54487f6d@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.patch.ca8f54487f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1255499407
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse/workers.nix b/nixos/modules/services/matrix/synapse/workers.nix
> @@ -0,0 +1,198 @@
> [...]
> +              description = "The replication listeners IP on the main synapse process";
> +            };
> +            worker_replication_http_port = mkOption {
> +              type = types.port;
> +              default = cfg.workers.mainReplicationPort;
> +              defaultText = literalExpression "config.services.matrix-synapse.workers.mainReplicationPort";
> +              description = "The replication listeners port on the main synapse process";
> +            };

As of synapse 1.84, these options are deprecated and `instance_map.main` should be configured in the shared configuration file instead. See https://matrix-org.github.io/synapse/latest/usage/configuration/config_documentation.html#worker_replication_host.
