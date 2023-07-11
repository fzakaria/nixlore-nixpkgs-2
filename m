From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Tue, 11 Jul 2023 09:36:03 +0000
Message-ID: <242026.rc1259478886@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1255509340@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1255509340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1259478886
X-GitHub-Login: SuperSandro2000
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

Having sleep loops in startup scripts is rather ugly and should be avoided at all cost. You are absolutely sure that systemd has nothing to solve this? Also isn't nixos-rebuild by default stopping and starting services?
