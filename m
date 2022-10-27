From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add opensearch package and module
Date: Thu, 27 Oct 2022 21:51:11 +0000
Message-ID: <197800.rc1007411342@nixpkgs.nixlore.dev>
In-Reply-To: <197800.patch.1c8d7fcedc71@nixpkgs.nixlore.dev>
References: <197800@nixpkgs.nixlore.dev> <197800.patch.1c8d7fcedc71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197800#discussion_r1007411342
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +          # Only set vm.max_map_count if lower than OpenSearch's required minimum
> +          # This avoids conflict if configured via boot.kernel.sysctl
> +          if [ `${pkgs.procps}/bin/sysctl -n vm.max_map_count` -lt 262144 ]; then
> +            ${pkgs.procps}/bin/sysctl -w vm.max_map_count=262144
> +          fi
> +        ''}
> +
> +        mkdir -m 0700 -p ${cfg.dataDir}

How about `systemd.services.opensearch.serviceConfig.StateDirectory = mkIf (cfg.dataDir == "/var/lib/opensearch") "opensearch";` instead?

Then we can set `description` of `dataDir` to:
```
        The data directory for OpenSearch.
        <note>
          <para>
            If left as the default value this directory will automatically be created
            before the OpenSearch server starts, otherwise you are responsible for ensuring
            the directory exists with appropriate ownership and permissions.
          </para>
        </note>
```
You can avoid many problems this way.
