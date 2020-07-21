From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Make redis URL configurable
Date: Tue, 21 Jul 2020 12:40:11 +0000
Message-ID: <93423.rc458064038@nixpkgs.nixlore.dev>
In-Reply-To: <93423.rc457716781@nixpkgs.nixlore.dev>
References: <93423@nixpkgs.nixlore.dev> <93423.rc457716781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93423#discussion_r458064038
X-GitHub-Login: dasJ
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

Sorry I was unclear. The socket connection is for my setup. The default is [here](https://github.com/NixOS/nixpkgs/blob/e9bf4ca80f55f33ad951e12c4eddb90d61afc1e7/nixos/modules/services/misc/gitlab.nix#L65).
