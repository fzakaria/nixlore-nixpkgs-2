From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Tue, 18 Apr 2023 01:56:02 +0000
Message-ID: <226218.rc1169411413@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1169411413
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,85 @@
> [...]
> -, fcitx5, fcitx5-gtk, ibus, uim #IME
> +, fcitx5
> +, fcitx5-gtk
> +, ibus
> +, uim #IME
>  , wrapGAppsHook #color picker in mlconfig
> -, Cocoa #Darwin
> +, imagelibChoice ? "gdk-pixbuf" # or mlimgloader depending on your bugs of choice

A better name would be

```suggestion
, imagelibEngine ? "gdk-pixbuf" # or mlimgloader depending on your bugs of choice
```

Also, before entering the mkDerivation, an assertion like

```nix
assert lib.elem imagelibEngine [ "gdk-pixbuf" "mlimgloader" ];
```
