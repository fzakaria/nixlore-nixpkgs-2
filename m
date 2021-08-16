From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add virtualHosts.<name>.listenAddresses option
Date: Mon, 16 Aug 2021 17:36:24 +0000
Message-ID: <134008.rc689730577@nixpkgs.nixlore.dev>
In-Reply-To: <134008.rc688988336@nixpkgs.nixlore.dev>
References: <134008@nixpkgs.nixlore.dev> <134008.rc688988336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134008#discussion_r689730577
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -36,10 +36,13 @@ let
> [...]
>      if hostOpts.listen != [] then hostOpts.listen
> -    else (
> -      optional (hostOpts.onlySSL || hostOpts.addSSL || hostOpts.forceSSL) { ip = "*"; port = 443; ssl = true; } ++
> -      optional (!hostOpts.onlySSL) { ip = "*"; port = 80; ssl = false; }
> +    else flatten (
> +      optional (hostOpts.onlySSL || hostOpts.addSSL || hostOpts.forceSSL) (map (addr: { ip = addr; port = 443; ssl = true; }) addrs) ++
> +      optional (!hostOpts.onlySSL) (map (addr: { ip = addr; port = 80; ssl = false; }) addrs)
>      );

I tested this out and without `flatten` a list of lists was produced... :thinking:
