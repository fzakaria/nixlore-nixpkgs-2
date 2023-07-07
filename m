From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Fri, 07 Jul 2023 09:20:04 +0000
Message-ID: <242026.rc1255525391@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1255512927@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1255512927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1255525391
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse/workers.nix b/nixos/modules/services/matrix/synapse/workers.nix
> @@ -0,0 +1,198 @@
> [...]
> +      in builtins.listToAttrs (lib.flip map workerList (worker: {
> +        name = "matrix-synapse-worker-${worker.name}";
> +        value = {
> +          description = "Matrix Synapse Worker";
> +          partOf = [ "matrix-synapse.target" ];
> +          wantedBy = [ "matrix-synapse.target" ];
> +          after = [ "matrix-synapse.service" ];
> +          requires = [ "matrix-synapse.service" ];

Pretty sure, what do you think looks wrong?
