From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Tue, 12 Sep 2023 09:59:42 +0000
Message-ID: <241973.rc1322786376@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1321990494@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1321990494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1322786376
X-GitHub-Login: Ma27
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

> It could also be funky stuff with nixos-rebuild generating new service files with a pkg-upgrade or something

@dali99 If `switch-to-configuration.pl` replaces units (and they have differences) a restart (in some cases a reload, but that's not relevant here) will be done. I'm very sure that this happens within the same transaction. The only exception would be if you have things that get stopped and started later on whereas others get restarted, that happens in multiple transactions IIRC, but this doesn't seem to be the case here.

@999eagle you're running this module for the longest time I guess. Just wondering do you remember any issues with synapse (with workers) getting up again after a deployment?

----

My problem is that right now everything seems to indicate that this isn't a problem anymore and systemd with the config we have in this PR works fine. I guess I'll ask in the nixos systemd channel if someone who probably has more inside knowledge about systemd can take a look and share their opinion, then we'll see how to proceed.

EDIT: before I do that, one more question @dali99 : under which circumstances did the workers actually crash? Just tested the following case: stopped `matrix-synapse.service` and restarted a worker. This gives a bunch of errors (obviously) in the worker (and also all the other workers that I didn't restart) because the replication was dead, but it didn't crash and recovered quickly when starting up synapse after that.
