From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Fri, 13 Oct 2023 10:17:11 +0000
Message-ID: <259357.rc1358072406@nixpkgs.nixlore.dev>
In-Reply-To: <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1358072406
X-GitHub-Login: h7x4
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

This option feels weirdly out of place. If you were to restructure the options so that the "config-file" options were isolated as their own submodule, you could automatically determine this based on whether the user had configured anything.

Else, I think it would be better to name it something like `useDeclarativeConfig` and make it an `mkEnableOption`.
