From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: using new variant of http2 directive
Date: Wed, 02 Aug 2023 22:49:08 +0000
Message-ID: <245891.rc1282484112@nixpkgs.nixlore.dev>
In-Reply-To: <245891.patch.cf7cea328785@nixpkgs.nixlore.dev>
References: <245891@nixpkgs.nixlore.dev> <245891.patch.cf7cea328785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245891#discussion_r1282484112
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -395,6 +395,9 @@ let
>          server {
>            ${concatMapStringsSep "\n" listenString hostListen}
>            server_name ${vhost.serverName} ${concatStringsSep " " vhost.serverAliases};
> +          ${optionalString (hasSSL && vhost.http2 && !oldHTTP2) ''
> +            http2 ${if vhost.http2 then "on" else "off"};
> +          ''}

```suggestion
          ${optionalString (hasSSL && vhost.http2 && !oldHTTP2) ''
            http2 on;
          ''}
```
