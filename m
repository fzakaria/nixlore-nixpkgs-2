From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: fix http3 configuration
Date: Sat, 05 Feb 2022 13:16:24 +0000
Message-ID: <146917.rc800056820@nixpkgs.nixlore.dev>
In-Reply-To: <146917.rc799664179@nixpkgs.nixlore.dev>
References: <146917@nixpkgs.nixlore.dev> <146917.rc799664179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146917#discussion_r800056820
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -254,20 +254,20 @@ let
> [...]
>          listenString = { addr, port, ssl, extraParameters ? [], ... }:
> -          "listen ${addr}:${toString port} "
> -          + optionalString ssl "ssl "
> +          (if ssl && vhost.http3 then "
> +          # UDP listener for **QUIC+HTTP/3
> +          listen ${addr}:${toString port} http3 "
> +          + optionalString vhost.default "default_server "
> +          + optionalString vhost.http3Reuseport "reuseport"

> services.nginx.virtualHosts."example.local".listen.*.extraParameters = [ "reuseport" ];

I just think it's more reasonable to write 

```
services.nginx.virtualHosts."example.local" = {
  addSSL = true;
  reuseport = true;
};
```

Instead of
```
services.nginx.virtualHosts."example.local" = {
  addSSL = true;
  listen = [
    {
        addr = "0.0.0.0";
        port = 443;
        ssl = true;
        extraParameters = [ "ssl" "http2" "reuseport" ];
    }
    {
        addr = "[::0];
        port = 443;
        ssl = true;
        extraParameters = [ "ssl" "http2" "reuseport" ];
    }
    {
        addr = "0.0.0.0";
        port = 80;
        extraParameters = [ "reuseport" ];
    }
    {
        addr = "[::0];
        port = 80;
        extraParameters = [ "reuseport" ];
    }
  ];
};
```
