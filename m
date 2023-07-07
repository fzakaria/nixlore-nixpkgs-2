From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Fri, 07 Jul 2023 09:41:08 +0000
Message-ID: <242026.rc1255555398@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1255508450@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1255508450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1255555398
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse/workers.nix b/nixos/modules/services/matrix/synapse/workers.nix
> @@ -0,0 +1,198 @@
> [...]
> +          environment.PYTHONPATH = lib.makeSearchPathOutput "lib" cfg.package.python.sitePackages [
> +            pluginsEnv
> +          ];
> +          serviceConfig = {
> +            Type = "notify";
> +            User = "matrix-synapse";
> +            Group = "matrix-synapse";
> +            Slice = "system-matrix-synapse.slice";

oop good catch, this is another copy-pasting oversight
