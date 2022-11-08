From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tangram won't work properly due to bwrap issues
Date: Tue, 08 Nov 2022 13:36:36 +0000
Message-ID: <197085.c1307234176@nixpkgs.nixlore.dev>
In-Reply-To: <197085@nixpkgs.nixlore.dev>
References: <197085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197085#issuecomment-1307234176
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iwanb thanks for the investigation. Unfortunately, https://github.com/NixOS/nixpkgs/commit/84fb39ef12a71caabd4fb4a87a4892497bcb2f7f does not really say why it was introduced so it is hard to tell if all use cases are handled. In addition to the fonts, I am aware of [Pipewire Jack module in `/run/current-system/sw/lib`](https://github.com/NixOS/nixpkgs/issues/110468).

Maybe the simplest work around would be moving the `/run/current-system` bind after the `XDG_DATA_DIRS` one:

```Shell
bwrap --ro-bind /nix/store /nix/store --ro-bind-try /run/current-system/sw/share/X11/fonts /run/current-system/sw/share/X11/fonts --ro-bind /run/current-system /run/current-system -- $(readlink $(which ls)) -l /run/current-system/
```

I would say this is really an issue with WebKitGTK – the same issue will likely happen on other systems if they use a symlink e.g. for `/usr/share`.

https://github.com/WebKit/WebKit/blob/31ac354cbeecf866f9a38f7b2f8f59f7975d3f6a/Source/WebKit/UIProcess/Launcher/glib/BubblewrapLauncher.cpp#L662

**Edit:** Looks like there is also an open issue for bubblewrap https://github.com/containers/bubblewrap/issues/390
