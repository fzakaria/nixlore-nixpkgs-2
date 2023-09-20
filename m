From: "JulianFP" <JulianFP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] TLS Support for Bacula
Date: Wed, 20 Sep 2023 17:54:02 +0000
Message-ID: <245923.rc1331995050@nixpkgs.nixlore.dev>
In-Reply-To: <245923.patch.38365b2952e1@nixpkgs.nixlore.dev>
References: <245923@nixpkgs.nixlore.dev> <245923.patch.38365b2952e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245923#discussion_r1331995050
X-GitHub-Login: JulianFP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -108,13 +128,94 @@ let
> [...]
> +          directive. If the TLSAllowed CN configuration directive is used,
> +          the client's x509 certificate Common Name must also correspond to
> +          one of the CN specified in the TLS Allowed CN directive. This directive
> +          is valid only for a server and not in client context. Standard from Bacula is 'yes'.
> +         '';
> +      };
> +      allowedCN = mkOption {
> +        type = types.attrsOf types.str;

```suggestion
        type = types.listOf types.str;
```
