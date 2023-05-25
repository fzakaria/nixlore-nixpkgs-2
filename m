From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: first-class PROXY protocol support
Date: Thu, 25 May 2023 18:41:54 +0000
Message-ID: <213510.rc1205887043@nixpkgs.nixlore.dev>
In-Reply-To: <213510.rc1204370278@nixpkgs.nixlore.dev>
References: <213510@nixpkgs.nixlore.dev> <213510.rc1204370278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213510#discussion_r1205887043
X-GitHub-Login: SuperSandro2000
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

lets use that one, better than ``defaultListen1``
