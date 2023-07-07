From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Fri, 07 Jul 2023 09:05:24 +0000
Message-ID: <242026.rc1255506804@nixpkgs.nixlore.dev>
In-Reply-To: <242026.patch.ca8f54487f6d@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.patch.ca8f54487f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1255506804
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse/workers.nix b/nixos/modules/services/matrix/synapse/workers.nix
> @@ -0,0 +1,198 @@
> [...]
> +        value = {
> +          description = "Matrix Synapse Worker";
> +          partOf = [ "matrix-synapse.target" ];
> +          wantedBy = [ "matrix-synapse.target" ];
> +          after = [ "matrix-synapse.service" ];
> +          requires = [ "matrix-synapse.service" ];
> +          environment.PYTHONPATH = lib.makeSearchPathOutput "lib" cfg.package.python.sitePackages [
> +            pluginsEnv

This should include the `LD_PRELOAD` variable from `default.nix` so using jemalloc is possible.
