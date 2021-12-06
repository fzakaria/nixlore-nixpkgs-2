From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Mon, 06 Dec 2021 19:30:20 +0000
Message-ID: <148637.rc763317005@nixpkgs.nixlore.dev>
In-Reply-To: <148637.rc762617423@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev> <148637.rc762617423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#discussion_r763317005
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -532,6 +532,34 @@ let
>              '';
>            });
>  
> +        createGreDevice = n: v: nameValuePair "${n}-netdev"
> +          (let
> +            deps = deviceDependency v.dev;
> +            greType = if v.type == "tun" then "gre" else "gretap";

Nice!  I didn't know about this option.
