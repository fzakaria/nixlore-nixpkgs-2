From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Tue, 08 Feb 2022 15:12:06 +0000
Message-ID: <143134.rc801740021@nixpkgs.nixlore.dev>
In-Reply-To: <143134.rc800231100@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.rc800231100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r801740021
X-GitHub-Login: erictapen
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

I agree here. Made it readonly in 15b4415790beaa22ccbb04d839473f2f69d7ca7c.

Not sure I understand your ZFS setup, but if your bind mounts are managed by systemd mounts, they are dependencies automatically! By setting `StateDirectory = "kanidm"` systemd adds `RequiresMountsFor=/var/lib/kanidm` to the unit. This way I'm able to have most of my directories in `/var/lib` as ZFS datasets without extra config.
