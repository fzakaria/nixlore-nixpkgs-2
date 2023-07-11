From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Tue, 11 Jul 2023 20:14:08 +0000
Message-ID: <242026.rc1260232919@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1255515397@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1255515397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1260232919
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse/synapse.md b/nixos/modules/services/matrix/synapse/synapse.md
> @@ -113,6 +113,31 @@ in {
>  }
>  ```
>  
> +### Workers {#module-services-matrix-synapse-workers}
> +
> +The synapse module also supports instantiating workers via the `services.matrix-synapse.workers.instances` option.

I guess since there's no longer any global worker options to set there's an argument to have the `federationSenders = n` just in the root module rather than in a `workers` submodule

It might be harder to split the file like this though, since the workers.nix file being the whole `workers` attribute is very simple currently.

Would prefer input from more maintainers on this.
