From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Fri, 21 Apr 2023 10:03:21 +0000
Message-ID: <226218.rc1173588955@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1169411413@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1169411413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1173588955
X-GitHub-Login: doronbehar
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

> A better name would be

That's an outdated diff @AndersonTorres . Now `gdk-pixbuf` is always used, as according to my tests it's almost impossible to change this build variable. See also [my previous comment](https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1170180796).
