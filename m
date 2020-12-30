From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-gc: add persistent and randomizeDelaySec options
Date: Wed, 30 Dec 2020 16:37:30 +0000
Message-ID: <107959.rc550254998@nixpkgs.nixlore.dev>
In-Reply-To: <107959.rc550251971@nixpkgs.nixlore.dev>
References: <107959@nixpkgs.nixlore.dev> <107959.rc550251971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107959#discussion_r550254998
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -21,13 +21,45 @@ in
>        };
>  
>        dates = mkOption {
> -        default = "03:15";
>          type = types.str;
> +        default = "weekly";
> +        example = "03:15";

I basically run after every update, so considering that the default to updates is to run at every `3:30` I think it is fine. However, this maybe a bad idea in SSDs :thinking: ? Don't know.

But I am also ok to changing the default, my only problem is changing the default and not documenting it, since someone somewhere maybe depending on the old default.
