From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: support syncthing gui and api over unix sockets
Date: Thu, 28 Sep 2023 23:44:21 +0000
Message-ID: <247343.rc1340754065@nixpkgs.nixlore.dev>
In-Reply-To: <247343.rc1339341345@nixpkgs.nixlore.dev>
References: <247343@nixpkgs.nixlore.dev> <247343.rc1339341345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247343#discussion_r1340754065
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -10,6 +10,28 @@ let
> [...]
> +  # curl connect over either http(s) or unix. string which tells curl how to
> +  # connect to the address. this works for https and unix.
> +  curlAddressArgs = path: let
> +    matchResult = builtins.match "^unix://(.*)" cfg.guiAddress;
> +  in
> +    if matchResult == null
> +    # for http and https we do nothing
> +    then "${cfg.guiAddress}/${path}"

That makes sense. My reasoning here was that the Syncthing docs say that all HTTP requests will be redirected to HTTPS when `gui.tls = true`, so I don't think the user ever really needs to worry about adding a protocol prefix to the `guiAddress`.

https://docs.syncthing.net/users/config.html#config-option-gui.tls
