From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Tue, 11 Jul 2023 09:25:48 +0000
Message-ID: <241973.rc1259466676@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1259466676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -666,13 +680,119 @@ in {
> [...]
> +                    ];
> +                    description = "Type of this worker";
> +                    default = "synapse.app.generic_worker";
> +                  };
> +                  worker_name = lib.mkOption {
> +                    type = types.str;
> +                    description = "Unique name for this worker";
> +                  };

If we change the type to attrsOf subdmoules then we could eliminate the worker_name setting similar to the other PR.
