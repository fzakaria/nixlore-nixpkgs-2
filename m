From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Make redis URL configurable
Date: Mon, 20 Jul 2020 22:02:05 +0000
Message-ID: <93423.rc457716781@nixpkgs.nixlore.dev>
In-Reply-To: <93423.patch.e9bf4ca80f55@nixpkgs.nixlore.dev>
References: <93423@nixpkgs.nixlore.dev> <93423.patch.e9bf4ca80f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93423#discussion_r457716781
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -311,6 +311,12 @@ in {
>          description = "Extra configuration in config/database.yml.";
>        };
>  
> +      redisUrl = mkOption {
> +        type = types.str;
> +        default = "redis://localhost:6379/";
> +        description = "Redis URL for all GitLab services except gitlab-shell";

What's the redis url for gitlab-shell?

Also, given this wasn't configurable before, does it make sense to default to the local unix socket?
