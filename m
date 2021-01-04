From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imv: 4.1.0 -> 4.2.0
Date: Mon, 04 Jan 2021 14:34:59 +0000
Message-ID: <108309.rc551352308@nixpkgs.nixlore.dev>
In-Reply-To: <108309.patch.4f927ee34182@nixpkgs.nixlore.dev>
References: <108309@nixpkgs.nixlore.dev> <108309.patch.4f927ee34182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108309#discussion_r551352308
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -1,61 +1,116 @@
> [...]
> +, libxkbcommon
>  , libGLU
> -, libheif
> +, wayland
> +, withFreeimage ? true
> +, freeimage
> +, withLibtiff ? true
> +, libtiff

I'm not sure if this practice has changed, but the pattern used to be
```
, withSomething ? true
, libsomething ? null
...
}:

assert withSomething -> libsomething != null;
```
so that the package can be called without `libsomething`.
