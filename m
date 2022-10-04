From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Tue, 04 Oct 2022 11:54:13 +0000
Message-ID: <193216.rc986772833@nixpkgs.nixlore.dev>
In-Reply-To: <193216.r1129790163@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.r1129790163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r986772833
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/nimbus/beacon-node.nix b/nixos/modules/services/blockchain/nimbus/beacon-node.nix
> @@ -0,0 +1,236 @@
> [...]
> +        };
> +
> +        jwtSecret = mkOption {
> +          type = types.nullOr types.str;
> +          default = null;
> +          example = "/var/run/nimbus/jwtsecret";
> +          description = mdDoc "Path of file with 32 bytes long JWT secret for Auth RPC endpoint.";
> +        };

```suggestion
        jwtSecret = mkOption {
          type = types.path;
          example = "/var/run/nimbus/jwtsecret";
          description = mdDoc "Path of file with 32 bytes long JWT secret for Auth RPC endpoint.";
        };
```

And please drop the assertion below.
