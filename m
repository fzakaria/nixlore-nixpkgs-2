From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Tue, 12 Sep 2023 13:43:30 +0000
Message-ID: <241973.rc1323067952@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1321990494@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1321990494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1323067952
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

> do you remember any issues with synapse (with workers) getting up again after a deployment?
> under which circumstances did the workers actually crash?

I think I had one crash like this a few months back when a new Synapse version required a database schema upgrade. Workers actually failed to start because the main process hadn't upgraded the database yet.

I haven't observed that behavior in quite a while though (despite multiple database schema upgrades happening), so it's either been fixed in some way by Synapse (probably by moving the `sd_notify` to happen after the schema upgrade is done) or it's a really weird edge case that's very hard to reproduce. I'm hoping it's the former, making a workaround for this no longer required.
