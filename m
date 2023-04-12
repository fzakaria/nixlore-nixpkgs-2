From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow arbitrary parameters in upstream servers
Date: Wed, 12 Apr 2023 20:19:11 +0000
Message-ID: <224688.rc1164608517@nixpkgs.nixlore.dev>
In-Reply-To: <224688.patch.2809915f19bd@nixpkgs.nixlore.dev>
References: <224688@nixpkgs.nixlore.dev> <224688.patch.2809915f19bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224688#discussion_r1164608517
X-GitHub-Login: SuperSandro2000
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

Shouldn't we introduce a generic option to add potential other arguments?
