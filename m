From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 06 Feb 2022 20:46:19 +0000
Message-ID: <143134.rc800231100@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.305573f8a6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r800231100
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -0,0 +1,335 @@
> [...]
> +          origin = lib.mkOption {
> +            description = "The origin of your kanidm instance. Must have https as protocol.";
> +            example = "https://idm.example.org";
> +            type = lib.types.str;
> +          };
> +          db_path = lib.mkOption {
> +            description = "Path to kanidm database.";
> +            default = "/var/lib/kanidm/kanidm.db";

With the hardening and the use of `StateDirectory=` this is option should probably be read-only.

Question for @Flakebi: At the same time I wonder how I could make this use my ZFS storage, which I'd usually want to bind mount to `/var/lib/kanidm`. Maybe by overriding `BindPaths` in the relevant units. However I wonder if that isn't a use case we could support natively.
