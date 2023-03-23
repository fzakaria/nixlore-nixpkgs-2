From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gollum: add options for user and group of gollum process
Date: Thu, 23 Mar 2023 13:53:07 +0000
Message-ID: <203621.rc1146234643@nixpkgs.nixlore.dev>
In-Reply-To: <203621.rc1143348523@nixpkgs.nixlore.dev>
References: <203621@nixpkgs.nixlore.dev> <203621.rc1143348523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203621#discussion_r1146234643
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
> @@ -91,18 +91,30 @@ in
> [...]
> +    };
>    };
>  
>    config = mkIf cfg.enable {
>  
> -    users.users.gollum = {
> -      group = config.users.users.gollum.name;
> +    users.users.gollum = mkIf (cfg.user == "gollum") {

My apologies, I wasn't aware this is a common pattern as @RaitoBezarius pointed out and also I didn't read the past discussion carefully enough. All good then!
