From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Wed, 09 Mar 2022 11:44:19 +0000
Message-ID: <163009.rc822563621@nixpkgs.nixlore.dev>
In-Reply-To: <163009.rc822052158@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.rc822052158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r822563621
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nbd.nix b/nixos/modules/services/networking/nbd.nix
> @@ -0,0 +1,152 @@
> [...]
> +          example = "10.10.0.1";
> +        };
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.server.enable {
> +    boot.kernelModules = [ "nbd" ];

The server needs the `nbd` module.  If it wasn't loaded, the server would just load it itself... until I set `ProtectKernelModules=true` and now it's not allowed to.  So, we need to do it manually.
