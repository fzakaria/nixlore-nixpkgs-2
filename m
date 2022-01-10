From: "danielphan2003" <danielphan2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: introduce several new options
Date: Mon, 10 Jan 2022 10:52:54 +0000
Message-ID: <147973.rc781080213@nixpkgs.nixlore.dev>
In-Reply-To: <147973.rc780859976@nixpkgs.nixlore.dev>
References: <147973@nixpkgs.nixlore.dev> <147973.rc780859976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147973#discussion_r781080213
X-GitHub-Login: danielphan2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -4,111 +4,159 @@ with lib;
> [...]
> +    let
> +      sslCertDir = config.security.acme.certs.${hostOpts.useACMEHost}.directory;
> +    in
>        ''
> -    else
> -      adaptedConfig;
> +        ${hostOpts.hostName} ${concatStringsSep " " hostOpts.serverAliases} {
> +          bind ${concatStringsSep " " hostOpts.listenAddresses}

Ohh it's actually because I was using an older nix expr of caddy that didn't include upstream systemd service. As a result I wasn't able to bind to :80 or :443. Ugh, if only overriding Go packages was straightforward, I wouldn't have use that nix expr in the first place.
