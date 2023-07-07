From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Fri, 07 Jul 2023 09:40:40 +0000
Message-ID: <242026.rc1255554760@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1255513755@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1255513755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1255554760
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse/workers.nix b/nixos/modules/services/matrix/synapse/workers.nix
> @@ -0,0 +1,198 @@
> [...]
> +    };
> +
> +    mainReplicationPort = mkOption {
> +      type = types.port;
> +      default = mainReplicationListener.port;
> +      defaultText = "Autoconfigured from main synapse config";
> +      description = "The replication listeners port on the main synapse process";
> +    };

I agree, they're probably just an aspect of when this tried to preserve the possibilty of running it on multiple hosts. It's not really necessary to expose these as options anymore
