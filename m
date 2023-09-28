From: "digtail" <digtail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: support syncthing gui and api over unix sockets
Date: Thu, 28 Sep 2023 10:57:49 +0000
Message-ID: <247343.rc1339937889@nixpkgs.nixlore.dev>
In-Reply-To: <247343.rc1339341345@nixpkgs.nixlore.dev>
References: <247343@nixpkgs.nixlore.dev> <247343.rc1339341345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247343#discussion_r1339937889
X-GitHub-Login: digtail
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

I don't think that is a good idea, because synchting has the functionality to do https too. the http/https protocol should be part of cfg.guiAddress already.
