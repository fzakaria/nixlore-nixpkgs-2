From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Mon, 18 Sep 2023 09:03:09 +0000
Message-ID: <241973.rc1328435670@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1321990494@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1321990494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1328435670
X-GitHub-Login: 999eagle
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

I have found a working solution for this in the most recent commit [24f6a70](https://github.com/NixOS/nixpkgs/pull/241973/commits/24f6a70abfa36d9a6c604bd324e4509e92777bc4). With this, doing a manual `systemctl stop matrix-synapse*.service` and `systemctl start --show-transaction matrix-synapse*.service` shows that all worker services now have a real dependency on the main service even during a manual start. Looking at the `systemctl status` output for all units shows that the main service started first and all worker services started around 7 seconds later.
