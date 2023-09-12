From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Tue, 12 Sep 2023 12:51:14 +0000
Message-ID: <241973.rc1322993152@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1321990494@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1321990494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1322993152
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

So, while I'm rather certain that the ordering stuff is fine here(Type=notify, `sd_notify(READY=1)` in synapse main happens _after_ successful schema migrations, restart of workers+synapse happens in a single transaction in switch-to-configuration.pl, some of the moving parts here might've changed over time), I don't want to discard the reports entirely.

First of all I've requested in the nixos/systemd channel on Matrix to take a look here, perhaps I've missed something.

After chatting with @mweinelt a bit, we agreed on the following approach:

* We'll observe this for a bit (i.e. await the next synapse bump with schema changes). We have at least two testers (@999eagle and me), though I'm happy for more folks to try this out!
* If we don't encounter any issues with workers failing to start up, we'll merge this into unstable.
* If there's still a case left that'll fail, there's a good chance that we'll catch this before the next branch-off.

My problem is that if we add this now, we'll have a bunch of code which is most likely a no-op (but as I said I may be wrong) that is hard to remove because we _think_ that it might cause issues that are hard to reproduce. That's why I'd like to have this cleared up now.
