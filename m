From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Wed, 24 May 2023 15:28:06 +0000
Message-ID: <213510.rc1204392567@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1204370278@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1204370278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1204392567
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -304,36 +304,54 @@ let
>          onlySSL = vhost.onlySSL || vhost.enableSSL;
>          hasSSL = onlySSL || vhost.addSSL || vhost.forceSSL;
>  
> +        # First evaluation of defaultListen based on a set of listen lines.
> +        defaultListen1 = listenLines:

`mkDefaultListenVhost` then? this is really some impl detail, I don't want to give too much meaning to it.
