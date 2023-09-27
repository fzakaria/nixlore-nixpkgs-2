From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: support syncthing gui and api over unix sockets
Date: Wed, 27 Sep 2023 23:37:03 +0000
Message-ID: <247343.rc1339339611@nixpkgs.nixlore.dev>
In-Reply-To: <247343.patch.8aec4b884652@nixpkgs.nixlore.dev>
References: <247343@nixpkgs.nixlore.dev> <247343.patch.8aec4b884652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247343#discussion_r1339339611
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -10,6 +10,28 @@ let
> [...]
> +  # api is serverd over the unix socket as well. this module uses the api to
> +  # merge the configuration. curl is used for this and supports unix sockets.
> +  # however the arguments are slightly different from an http request. the
> +  # function `curlAddressArgs` returns a given path the correct string to make
> +  # curl connect over either http(s) or unix. string which tells curl how to
> +  # connect to the address. this works for https and unix.
> +  curlAddressArgs = path: let
> +    matchResult = builtins.match "^unix://(.*)" cfg.guiAddress;

I don't know about requiring a non-standard `unix://` prefix. The user could also easily write `unix://tmp/st.sock` which would match on `tmp/st.sock` (not an absolute path and will lead to subtle confusing errors). Couldn't we just check if the address starts with a `/`? We would also be making sure the address we get is an absolute path, and that's very important here.

Also, according to the [Syncthing docs](https://docs.syncthing.net/users/syncthing.html#cmdoption-gui-address) the GUI address has to be a plain file path like `/tmp/foo` for it to be recognized as a Unix socket path. This might be why you were getting an error earlier.
