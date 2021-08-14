From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add virtualHosts.<name>.listenAddresses option
Date: Sat, 14 Aug 2021 20:26:24 +0000
Message-ID: <134008.rc688988336@nixpkgs.nixlore.dev>
In-Reply-To: <134008.patch.98e354074fdd@nixpkgs.nixlore.dev>
References: <134008@nixpkgs.nixlore.dev> <134008.patch.98e354074fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134008#discussion_r688988336
X-GitHub-Login: roberth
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

```suggestion
    else
      optionals (hostOpts.onlySSL || hostOpts.addSSL || hostOpts.forceSSL) (map (addr: { ip = addr; port = 443; ssl = true; }) addrs) ++
      optionals (!hostOpts.onlySSL) (map (addr: { ip = addr; port = 80; ssl = false; }) addrs);
```

This should be equivalent.
