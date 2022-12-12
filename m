From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libverto: init at 0.3.2
Date: Mon, 12 Dec 2022 15:06:02 +0000
Message-ID: <205778.rc1045946231@nixpkgs.nixlore.dev>
In-Reply-To: <205778.rc1045905730@nixpkgs.nixlore.dev>
References: <205778@nixpkgs.nixlore.dev> <205778.rc1045905730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205778#discussion_r1045946231
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libverto/default.nix b/pkgs/development/libraries/libverto/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +  ];
> +
> +  buildInputs =
> +    optional glibSupport glib

It makes indentation a bit strange in Emacs `nix-mode`: it tries to align all below the previous string, making something like 

```nix
buildInputs = optional glibSupport glib
              ++ optional libevSupport libev
              ++ optional libeventSupport libevent;
```
