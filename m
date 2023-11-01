From: "maxaudron" <maxaudron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Wed, 01 Nov 2023 13:57:23 +0000
Message-ID: <259357.rc1378837372@nixpkgs.nixlore.dev>
In-Reply-To: <259357.rc1358079149@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.rc1358079149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1378837372
X-GitHub-Login: maxaudron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -10,89 +10,406 @@ let
> [...]
> +                        password = mkOption {
> +                          type = types.nullOr types.str;
> +                          default = null;
> +                          description = ''
> +                            Specifies the Postgres connection user password. Warning: do not set confidential
> +                            information here because it is world-readable in the Nix store.
> +                          '';
> +                        };

Same as bindPassword, these should be set through environmentFile, i've added that to the description
