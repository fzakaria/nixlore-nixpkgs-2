From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: update description in compression modules
Date: Mon, 27 Mar 2023 11:51:45 +0000
Message-ID: <223091.rc1149199266@nixpkgs.nixlore.dev>
In-Reply-To: <223091.rc1149180108@nixpkgs.nixlore.dev>
References: <223091@nixpkgs.nixlore.dev> <223091.rc1149180108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223091#discussion_r1149199266
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -185,7 +185,6 @@ let
>        ''}
>  
>        ${optionalString cfg.recommendedGzipSettings ''
> -        # https://docs.nginx.com/nginx/admin-guide/web-server/compression/

And, if I move it a little higher, with compression disabled, the configuration will look like this:
```
  ssl_protocols TLSv1.2 TLSv1.3;
  ssl_ciphers ...;
  # https://docs.nginx.com/nginx/admin-guide/web-server/compression/
  # $connection_upgrade is used for websocket proxying
  map $http_upgrade $connection_upgrade {

```
```
