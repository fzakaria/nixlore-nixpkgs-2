From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: init package and module at 0.22.1
Date: Sun, 22 Oct 2023 22:31:20 +0000
Message-ID: <258030.rc1367980088@nixpkgs.nixlore.dev>
In-Reply-To: <258030.patch.fceab39de220@nixpkgs.nixlore.dev>
References: <258030@nixpkgs.nixlore.dev> <258030.patch.fceab39de220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258030#discussion_r1367980088
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,95 @@
> [...]
> +      };
> +
> +      ip = mkOption {
> +        type = types.str;
> +        default = "0.0.0.0";
> +        example = "::1";
> +        description = "The ip that the server should bind to.";
> +      };

I suspect calling this ip is a bit misleading. It probably resolves strings such as `localhost` as well, so it should be called something like `host` or `listenAddress`.
