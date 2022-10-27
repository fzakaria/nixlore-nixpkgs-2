From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add opensearch package and module
Date: Thu, 27 Oct 2022 21:49:19 +0000
Message-ID: <197800.rc1007410270@nixpkgs.nixlore.dev>
In-Reply-To: <197800.patch.1c8d7fcedc71@nixpkgs.nixlore.dev>
References: <197800@nixpkgs.nixlore.dev> <197800.patch.1c8d7fcedc71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197800#discussion_r1007410270
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +        TimeoutStartSec = "infinity";
> +      };
> +      preStart = ''
> +        ${optionalString (!config.boot.isContainer) ''
> +          # Only set vm.max_map_count if lower than OpenSearch's required minimum
> +          # This avoids conflict if configured via boot.kernel.sysctl
> +          if [ `${pkgs.procps}/bin/sysctl -n vm.max_map_count` -lt 262144 ]; then
> +            ${pkgs.procps}/bin/sysctl -w vm.max_map_count=262144

Use `boot.kernel.sysctl` instead.
