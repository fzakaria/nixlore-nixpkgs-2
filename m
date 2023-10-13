From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Fri, 13 Oct 2023 10:25:44 +0000
Message-ID: <259357.rc1358080708@nixpkgs.nixlore.dev>
In-Reply-To: <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1358080708
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -10,89 +10,406 @@ let
> [...]
> +                    default = "Database";
> +                    description = ''
> +                      Specify the backend used to authenticate users to quassel. Either "Database" to
> +                      use quassel database or "Ldap" to use an external LDAP Server
> +                    '';
> +                  };
> +
> +                  ldap = mkOption {

Same thing as with the postgres API, this API is a little bit weird. I would strongly prefer either flattening it, or ignoring non-relevant options
