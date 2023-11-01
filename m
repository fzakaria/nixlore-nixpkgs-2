From: "maxaudron" <maxaudron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Wed, 01 Nov 2023 13:53:37 +0000
Message-ID: <259357.rc1378832795@nixpkgs.nixlore.dev>
In-Reply-To: <259357.rc1358061684@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.rc1358061684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1378832795
X-GitHub-Login: maxaudron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -10,89 +10,406 @@ let
> [...]
> +
> +                  pgsql = mkOption {
> +                    description = ''
> +                      Configuration for PostgreSQL Connection if `''${services.quassel.settings.db.type}` is set to "PostgreSQL".
> +
> +                      TCP and UNIX Sockets are supported
> +                    '';
> +                    default = null;

I've kept the namespacing and removed the nulling, which was not needed anyways, slipped in from a previous attempt
