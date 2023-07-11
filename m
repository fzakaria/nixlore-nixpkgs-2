From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Tue, 11 Jul 2023 19:40:45 +0000
Message-ID: <242026.rc1260200674@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1255509340@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1255509340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1260200674
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse/workers.nix b/nixos/modules/services/matrix/synapse/workers.nix
> @@ -0,0 +1,198 @@
> [...]
> +            Group = "matrix-synapse";
> +            Slice = "system-matrix-synapse.slice";
> +            WorkingDirectory = cfg.dataDir;
> +            ExecStartPre = pkgs.writers.writeBash "wait-for-synapse" ''
> +              while ! systemctl is-active -q matrix-synapse.service; do
> +                  sleep 1
> +              done
> +            '';

We didn't use to have this in the module this was ported from, and there were loads of problems.

The only systemd native way I could imagine fixing this would be setting the restart options to keep retrying after failure indefinetly. But that's IMO an even worse solution than this
