From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tangram won't work properly due to bwrap issues
Date: Mon, 07 Nov 2022 22:20:51 +0000
Message-ID: <197085.c1306306658@nixpkgs.nixlore.dev>
In-Reply-To: <197085@nixpkgs.nixlore.dev>
References: <197085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197085#issuecomment-1306306658
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be triggered by this change in webkitgtk (in 2.38.0): https://github.com/WebKit/WebKit/commit/31ac354cbeecf866f9a38f7b2f8f59f7975d3f6a

which means, along with this nixos patch:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/webkitgtk/fix-bubblewrap-paths.patch

bubblewrap gets called this way:
```
$ bwrap --ro-bind /nix/store /nix/store --ro-bind /run/current-system /run/current-system --ro-bind-try /run/current-system/sw/share/fonts /run/current-system/sw/share/fonts -- $(realpath $(which true))
bwrap: Can't mkdir parents for /run/current-system/sw/share/fonts: No such file or directory
```
which does not work AFAIK because `/run/current-system/sw` is a symlink.

Not sure what would be the best fix, maybe the `--ro-bind /run/current-system /run/current-system` bind mount could be removed if all use cases are handled in webkit itself?

Or maybe we can patch this as well (which was added to fix similar problems: https://github.com/WebKit/WebKit/commit/6a87eb254ef57a986a1a6ce9a3a4b66928afeb65):
https://github.com/WebKit/WebKit/blob/wpewebkit-2.38.2/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp#L199

Changing the condition to this would do the trick I think:
```
   if (!g_str_has_prefix(path, "/etc/") && !g_str_has_prefix(path, "/run/current-system/"))
        args.appendVector(Vector<CString>({ bindType, path, path }));
```
@jtojnar
