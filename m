From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow arbitrary parameters in upstream servers
Date: Fri, 14 Apr 2023 08:59:08 +0000
Message-ID: <224688.rc1166533638@nixpkgs.nixlore.dev>
In-Reply-To: <224688.rc1164608517@nixpkgs.nixlore.dev>
References: <224688@nixpkgs.nixlore.dev> <224688.rc1164608517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224688#discussion_r1166533638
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
> +        server ${name} ${optionalString (server.failTimeout != "10") "fail_timeout=${server.failTimeout}"} ${optionalString server.backup "backup"};

Addede `extraOptions`.
