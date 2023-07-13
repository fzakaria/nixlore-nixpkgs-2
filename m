From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trust-dns: init
Date: Thu, 13 Jul 2023 19:44:34 +0000
Message-ID: <243244.rc1262988503@nixpkgs.nixlore.dev>
In-Reply-To: <243244.rc1262392130@nixpkgs.nixlore.dev>
References: <243244@nixpkgs.nixlore.dev> <243244.rc1262392130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243244#discussion_r1262988503
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/trust-dns.nix b/nixos/modules/services/networking/trust-dns.nix
> @@ -0,0 +1,175 @@
> [...]
> +        default = pkgs.trust-dns;
> +        defaultText = "pkgs.trust-dns";
> +        description = mdDoc ''
> +          Trust-dns package to use.
> +          Only `bin/named` need be provided: the other trust-dns utilities (client and resolver) are not needed.
> +        '';
> +      };
> +      quiet = mkOption {

yeah, these are CLI args, and they're the only logging related CLI args: https://github.com/bluejekyll/trust-dns/tree/main/bin/src/trust-dns.rs#L275

supposedly one can [set logging within the config file](https://github.com/bluejekyll/trust-dns/tree/main/crates/server/src/config/mod.rs#L57) (i.e. via this module's `settings.log_level` option), but when i tried that it was overwridden by what the CLI deteremines (even if no --debug or --quiet) -- possibly a bug.

so we're stuck with something like this. if you prefer, i could expose `settings.log_level` only (on the assumption that upstream fixes it in a future release), and derive the `--debug` or `--quiet` CLI flags from that (which we could remove after log_level is fixed). i don't have a strong preference.
