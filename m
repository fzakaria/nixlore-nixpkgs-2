From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Sun, 11 Feb 2024 05:23:24 +0000
Message-ID: <239916.rc1485470471@nixpkgs.nixlore.dev>
In-Reply-To: <239916.patch.19f60c1f9841@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.patch.19f60c1f9841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1485470471
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
> @@ -0,0 +1,422 @@
> [...]
> +        default = null;
> +        type = types.nullOr types.path;
> +      };
> +
> +      HTTP_AUTH_IP_WHITELIST = mkOption {
> +        description = "comma separated list of ips allowed to upload without being challenged an http auth";
> +        default = [ ];
> +        type = with types; listOf str;

I'd prefer uses of `with` like this are also removed but its much less important than the top most one and is a preference thing.
