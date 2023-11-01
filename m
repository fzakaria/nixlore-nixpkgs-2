From: "maxaudron" <maxaudron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Wed, 01 Nov 2023 08:23:28 +0000
Message-ID: <259357.rc1378512231@nixpkgs.nixlore.dev>
In-Reply-To: <259357.rc1358072406@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.rc1358072406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1378512231
X-GitHub-Login: maxaudron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -10,89 +10,406 @@ let
> [...]
> +            configFromEnvironment = mkOption {
> +              default = false;
> +              type = types.bool;
> +              description = ''
> +                Configure quassels authenticator and database settings using environment variables,
> +                Instead of imperatively setting it up using the setup wizard during first connection to the quassel core.
> +              '';
> +            };

The only options this effects are the db and auth sections, so these are already kinda separated, however as soon as `--config-from-environment` is active both the db backend and auth backend need to be set in the environment variables or the core errors on startup.
Also not sure of how to best enable it based on changes, as the core does not provide defaults for these values. we could introduce an enable options in both db and auth, and enable the flag according to that, but as stated, enabling one, would enable both. Potentially unintentionally disabling whatever configs the user might have configured "manually" via the core setup.
