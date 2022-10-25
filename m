From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Tue, 25 Oct 2022 10:54:08 +0000
Message-ID: <197613.rc1004328655@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1003823526@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1003823526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1004328655
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,165 @@
> [...]
> +          If you are providing TLS certificates directly to the Coder server, you must use a single certificate for the root and wildcard domains
> +        '';
> +        default = null;
> +        example = "*.coder.example.com";
> +      };
> +
> +      postgresqlUrl = mkOption {
> +        type = types.nullOr types.str;

I will assert it, so we can drop the embedded postgres server
