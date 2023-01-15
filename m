From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: Create data folder and auth database
Date: Sun, 15 Jan 2023 16:25:32 +0000
Message-ID: <210935.rc1070634544@nixpkgs.nixlore.dev>
In-Reply-To: <210935.rc1070630108@nixpkgs.nixlore.dev>
References: <210935@nixpkgs.nixlore.dev> <210935.rc1070630108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210935#discussion_r1070634544
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -59,6 +59,10 @@ in
>          systemPackages = [ cfg.package ];
>        };
>  
> +      services.uptime-kuma.settings = {
> +        auth-file = "/var/lib/ntfy-sh/user.db";

I feel it is a nice default to have for this module. It makes it usable out of the box while still leaving the chance for the user to change this config.
Creating the data folder is not actually needed to run ntfy-sh, it is needed to create users to I feel these two issues are bundled.
