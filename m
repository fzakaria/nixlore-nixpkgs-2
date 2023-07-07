From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Fri, 07 Jul 2023 09:14:43 +0000
Message-ID: <242026.rc1255518586@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1255509340@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1255509340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1255518586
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

This is for when `nixos-rebuild switch` runs `systemctl restart`. systemd for some reason does not respect after when _restarting_ a service.
