From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome builtin screenshot tries to write a file with null filename
Date: Sat, 02 Oct 2021 04:26:12 +0000
Message-ID: <94130.c932679306@nixpkgs.nixlore.dev>
In-Reply-To: <94130@nixpkgs.nixlore.dev>
References: <94130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94130#issuecomment-932679306
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [source line](https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/3.36.4/js/ui/screenshot.js#L75), it is likely caused by the pictures directory not being assigned correctly.

One difference I see is that I have the directory paths quoted. And, indeed, when I remove quotes from the `XDG_PICTURES_DIR="$HOME/Pictures"` line in my `~/.config/user-dirs.dirs`, I get `null`:

```ShellSession
$ nix shell -f 'channel:nixos-unstable' gjs -c gjs -c "print(imports.gi.GLib.get_user_special_dir(imports.gi.GLib.UserDirectory.DIRECTORY_PICTURES),)"
null
```
