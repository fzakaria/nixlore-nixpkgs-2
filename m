From: "maxaudron" <maxaudron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Wed, 18 Oct 2023 09:42:33 +0000
Message-ID: <259357.rc1363574587@nixpkgs.nixlore.dev>
In-Reply-To: <259357.rc1358113470@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.rc1358113470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1363574587
X-GitHub-Login: maxaudron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -10,89 +10,406 @@ let
> [...]
> +                        bindPassword = mkOption {
> +                          type = types.nullOr types.str;
> +                          default = null;
> +                          description = ''
> +                            Specifies the LDAP authenticator bind password. Warning: do not set
> +                            confidential information here because it is world-readable in the Nix store.
> +                          '';
> +                        };

These should be set through `environmentFile`, i've added that to the description
