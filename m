From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Mon, 24 Oct 2022 22:23:08 +0000
Message-ID: <197613.rc1003823526@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1003823526
X-GitHub-Login: azahi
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

We must assert that this is not null. If we force the user to specify the connection string, we could avoid dealing with "automation" that the service does by itself. Here's the relevant doc [bit](https://coder.com/docs/coder-oss/latest/admin/configure#postgresql-database).
