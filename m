From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: add persistent option
Date: Wed, 30 Dec 2020 12:36:02 +0000
Message-ID: <107957.rc550180239@nixpkgs.nixlore.dev>
In-Reply-To: <107957.rc550178562@nixpkgs.nixlore.dev>
References: <107957@nixpkgs.nixlore.dev> <107957.rc550178562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107957#discussion_r550180239
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -63,13 +63,16 @@ in {
>        };
>  
>        dates = mkOption {
> -        default = "04:40";
>          type = types.str;
> +        default = "daily";

Because of security. Currently if you just enable auto-upgrade it will never run on laptop (unless you keep it running over night, but who does it with laptops?). So user might expect to get security fixes, but he doesn't.
