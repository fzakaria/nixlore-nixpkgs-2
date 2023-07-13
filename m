From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trust-dns: init
Date: Thu, 13 Jul 2023 10:57:43 +0000
Message-ID: <243244.rc1262392130@nixpkgs.nixlore.dev>
In-Reply-To: <243244.patch.64645a696a48@nixpkgs.nixlore.dev>
References: <243244@nixpkgs.nixlore.dev> <243244.patch.64645a696a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243244#discussion_r1262392130
X-GitHub-Login: happysalada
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

rather than 2 options, I would think something like
```
    logLevel = mkOption {
      description = lib.mdDoc "Logging verbosity.";
      default = "ERROR";
      type = types.nullOr (types.enum ["DEBUG" "INFO" "WARN" "ERROR"]);
    };
```
would make more sense personally.
