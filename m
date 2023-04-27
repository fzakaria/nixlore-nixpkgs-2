From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow arbitrary parameters in upstream servers
Date: Thu, 27 Apr 2023 17:53:21 +0000
Message-ID: <224688.rc1179510223@nixpkgs.nixlore.dev>
In-Reply-To: <224688.rc1179485426@nixpkgs.nixlore.dev>
References: <224688@nixpkgs.nixlore.dev> <224688.rc1179485426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224688#discussion_r1179510223
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -105,7 +105,7 @@ let
>    upstreamConfig = toString (flip mapAttrsToList cfg.upstreams (name: upstream: ''
>      upstream ${name} {
>        ${toString (flip mapAttrsToList upstream.servers (name: server: ''
> -        server ${name} ${optionalString server.backup "backup"};
> +        server ${name} ${optionalString server.backup "backup"} ${optionalString (server.extraOptions != []) "${concatStringsSep " " server.extraOptions}"};

I was also unable to rename the parameter:
```
    (mkRenamedOptionModule [ "services" "nginx" "upstreams" "" "servers" "backup" ] [ "services" "nginx" "upstreams" "" "servers" "extraOptions" ])
```
```
error: The option `services.nginx.upstreams' in module `/home/user/nixpkgs/nixos/modules/services/web-servers/nginx/default.nix' would be a parent of the following options, but its type `attribute set of (submodule)' does not support nested options.
        - option(s) with prefix `services.nginx.upstreams.""' in module `/home/lafiel/nixpkgs/nixos/modules/services/web-servers/nginx/default.nix'
(use '--show-trace' to show detailed location information)
building Nix...
```
