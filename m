From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: support syncthing gui and api over unix sockets
Date: Wed, 27 Sep 2023 22:38:50 +0000
Message-ID: <247343.rc1339297851@nixpkgs.nixlore.dev>
In-Reply-To: <247343.patch.8aec4b884652@nixpkgs.nixlore.dev>
References: <247343@nixpkgs.nixlore.dev> <247343.patch.8aec4b884652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247343#discussion_r1339297851
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -10,6 +10,28 @@ let
> [...]
> +    # for http and https we do nothing
> +    then "${cfg.guiAddress}/${path}"
> +    # for unix sockets use the `--unix-socket` flag to tell curl
> +    # where the socket is located in the filesystem. curl still
> +    # expects a host segment in the http target location. that means
> +    # the location must not start with a `/` character. that is why
> +    # there is the `.` character at the end of the string. the dot
> +    # will not show up in the actual http request.

Like above, how about just:
```
# cfg.guiAddress is a Unix socket address.
```
