From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 12:10:34 +0000
Message-ID: <241973.rc1320758184@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320758184
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -727,13 +784,124 @@ in {
> [...]
> +                  Enabling this will add a replication listener to the default
> +                  value of `services.matrix-synapse.settings.listeners` and configure that
> +                  listener as `services.matrix-synapse.settings.instance_map.main`.
> +                  If you set either of those options, make sure to configure a replication
> +                  listener yourself.
> +
> +                  A redis server is required for running workers. A local one can be enabled
> +                  using `services.matrix-synapse.configureRedisLocally`.

I think it might also be reasonable to explain that this is the place where to add worker-specific config that overrides stuff from the "shared" config (i.e. the declarations from `services.matrix-synapse.settings`). E.g. the shared config sets `enable_media_repo = false` whereas the media_repo worker's config sets it to `true` in here. This may be rather obvious when configuring synapse by hand because you specify multiple `-c` options with shared config and worker-specific config. This is however not transparent by this module (which is absolutely OK), but may cause to confusion (exhibit A: myself who was wondering how to do worker-specific config in here ;-) ).
