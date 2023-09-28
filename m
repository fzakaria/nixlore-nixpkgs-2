From: "digtail" <digtail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: support syncthing gui and api over unix sockets
Date: Thu, 28 Sep 2023 10:57:36 +0000
Message-ID: <247343.rc1339937251@nixpkgs.nixlore.dev>
In-Reply-To: <247343.rc1339339611@nixpkgs.nixlore.dev>
References: <247343@nixpkgs.nixlore.dev> <247343.rc1339339611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247343#discussion_r1339937251
X-GitHub-Login: digtail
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

if we really want to do validity checks on the url we should do that with assertions. syncthing's --gui-address override needs the unix://prefix, otherwise it will be ignored. however, given how the syncthing docs read (`UNIX socket location (/var/run/st.sock)`) and the arguments you brought up, I'm in favor of inserting the unix:// when assembling the cli arguments and having the user specify an absolute path.
