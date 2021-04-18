From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic package and boringssl update
Date: Sun, 18 Apr 2021 17:05:52 +0000
Message-ID: <119813.rc615426644@nixpkgs.nixlore.dev>
In-Reply-To: <119813.patch.953079454860@nixpkgs.nixlore.dev>
References: <119813@nixpkgs.nixlore.dev> <119813.patch.953079454860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119813#discussion_r615426644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -249,7 +249,12 @@ let
> [...]
>            + optionalString vhost.default "default_server "
>            + optionalString (extraParameters != []) (concatStringsSep " " extraParameters)
> -          + ";";
> +          + ";"
> +          + (if ssl && vhost.http3 then ''
> +          listen ${addr}:${toString port} http3 reuseport;  # UDP listener for QUIC+HTTP/3
> +          add_header Alt-Svc 'h3=":443"';   # Advertise that HTTP/3 is available
> +          add_header QUIC-Status $quic;     # Sent when QUIC was used

```suggestion
          # UDP listener for **QUIC+HTTP/3
          listen ${addr}:${toString port} http3 reuseport;
          # Advertise that HTTP/3 is available
          add_header Alt-Svc 'h3=":443"';
          # Sent when QUIC was used
          add_header QUIC-Status $quic;
```
