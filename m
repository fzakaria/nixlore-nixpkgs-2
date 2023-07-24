From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 20:51:23 +0000
Message-ID: <244941.rc1272742818@nixpkgs.nixlore.dev>
In-Reply-To: <244941.rc1272685830@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.rc1272685830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272742818
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,1001 +1,254 @@
> [...]
> -              type = types.str;
> -              default = "/etc/ssl/certs/ca-certificates.crt";
> -              example = "server-cert.pem,root.pem";
> -              description = lib.mdDoc ''
> -                Root CA for LDAP TLS in PEM format.
> -              '';
> -            };
> +          dhParamPath = mkOption {

This is a bit problematic due to https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272739734

The other non-declared settings have a sensible default. These don't. While I could remove the declarations and make the `ReadOnlyPath` stuff work using some trickery with `cfg.settings ? option`, I feel like it would make it even worse.
