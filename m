From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Fri, 07 Jul 2023 09:36:37 +0000
Message-ID: <242026.rc1255548384@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1255499407@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1255499407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1255548384
X-GitHub-Login: D4ndellion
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

When I saw your instance map and the documentation describing IT MUST be there I was very confused as to why the module has worked. But this makes sense
