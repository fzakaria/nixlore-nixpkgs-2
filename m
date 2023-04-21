From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use more lib.optionalString
Date: Fri, 21 Apr 2023 14:15:38 +0000
Message-ID: <222080.rc1173821662@nixpkgs.nixlore.dev>
In-Reply-To: <222080.patch.327b0cff7aed@nixpkgs.nixlore.dev>
References: <222080@nixpkgs.nixlore.dev> <222080.patch.327b0cff7aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222080#discussion_r1173821662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -318,15 +318,15 @@ let
> [...]
>            + optionalString vhost.default "default_server "
>            + optionalString vhost.reuseport "reuseport "
>            + optionalString (extraParameters != []) (concatStringsSep " " (
>              let inCompatibleParameters = [ "ssl" "proxy_protocol" "http2" ];
>                  isCompatibleParameter = param: !(any (p: p == param) inCompatibleParameters);
>              in filter isCompatibleParameter extraParameters))
> -          + ";" else "")
> +          + ";")

```suggestion
          (optionalString (ssl && vhost.quic) ("
            listen ${addr}:${toString port} quic "
          + optionalString vhost.default "default_server "
          + optionalString vhost.reuseport "reuseport "
          + optionalString (extraParameters != []) (concatStringsSep " " (
            let inCompatibleParameters = [ "ssl" "proxy_protocol" "http2" ];
                isCompatibleParameter = param: !(any (p: p == param) inCompatibleParameters);
            in filter isCompatibleParameter extraParameters))
          + ";" else "")
          + ";"))
```
Can someone test if this fixes it? I am lacking the time today.
