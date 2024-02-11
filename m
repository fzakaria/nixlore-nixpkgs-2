From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Sun, 11 Feb 2024 05:24:32 +0000
Message-ID: <239916.rc1485470778@nixpkgs.nixlore.dev>
In-Reply-To: <239916.rc1242198391@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.rc1242198391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1485470778
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
> @@ -0,0 +1,434 @@
> [...]
> +        default = null;
> +        type = types.nullOr types.str;
> +      };
> +
> +      GA_KEY = mkOption {
> +        description = "google analytics key for the front end";
> +        default = null;
> +        type = types.nullOr types.str;

plain text secrets are never fun. If an alternative way to get the secret to the service exists you should certainly be using that, I'd say this should be removed if there is any alternative.
