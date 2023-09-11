From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Mon, 11 Sep 2023 19:48:24 +0000
Message-ID: <241973.rc1322004098@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1321990494@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1321990494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1322004098
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -784,64 +988,123 @@ in {
> [...]
> +            name = "matrix-synapse-worker-${name}";
> +            value = lib.mkMerge [
> +              baseServiceConfig
> +              {
> +                description = "Synapse Matrix worker ${name}";
> +                # make sure the main process starts first for potential database migrations
> +                after = [ "matrix-synapse.service" ];
> +                serviceConfig = {

I have conflicting information about this: On one hand this _should_ not be necessary, but in real deployments we have noticed that without it synapse workers will fail whenever there's a schema upgrade and you run `nixos-rebuild switch`

Solutions as I see it is either that script, or we could change some of the systemd startLimit stuff to either make it wait longer between restarts (so it doesn't reach it's burstLimit) or adjust the burst limits so that it just keeps trying.

I prefer the wait for script

Alternatively we could assume we're wrong in our observations and that this is a non-issue, but I suspect we're going to end up with adding something similar here in a couple of months then anyways.
