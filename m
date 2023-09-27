From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: support syncthing gui and api over unix sockets
Date: Wed, 27 Sep 2023 22:37:06 +0000
Message-ID: <247343.rc1339296672@nixpkgs.nixlore.dev>
In-Reply-To: <247343.patch.8aec4b884652@nixpkgs.nixlore.dev>
References: <247343@nixpkgs.nixlore.dev> <247343.patch.8aec4b884652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247343#discussion_r1339296672
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -10,6 +10,28 @@ let
> [...]
> +  # function `curlAddressArgs` returns a given path the correct string to make
> +  # curl connect over either http(s) or unix. string which tells curl how to
> +  # connect to the address. this works for https and unix.
> +  curlAddressArgs = path: let
> +    matchResult = builtins.match "^unix://(.*)" cfg.guiAddress;
> +  in
> +    if matchResult == null
> +    # for http and https we do nothing

I believe this distinction between HTTP and Unix sockets is incorrect. We're still sending HTTP packets to the Unix socket address. How about:
```
# cfg.guiAddress is a network address
```
