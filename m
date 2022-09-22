From: "qcloutier" <qcloutier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Thu, 22 Sep 2022 23:03:40 +0000
Message-ID: <119433.c1255642890@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-1255642890
X-GitHub-Login: qcloutier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you have home manager, you could try something like the following (untested):
> 
> ```nix
> home.file.".local/share/flatpak/overrides/global".text = ''
>   [Context]
>   filesystems=/run/current-system/sw/share/X11/fonts:ro;/nix/store:ro
> '';
> ```
> 
> Or just add those in Flatseal. Or edit the `~/.local/share/flatpak/overrides/global` file manually. That should be slightly safer.

Doing this causes a lot of applications to break. Some apps such as Pika Backup and Clapper won't launch at all. For example, NewsFlash complains about the following:

```
/usr/lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/zdv5zz22wnanyz634h9x8g7mh5hk82m3-libproxy-0.4.17/lib/libproxy.so.1)
Failed to load module: /nix/store/b8fczjp513jvmp1y0y24rrl5ak5yz7sb-glib-networking-2.72.2/lib/gio/modules/libgiolibproxy.so
```

It seems the only reliable solution is copying the fonts / icons to my `$HOME`. Which really sucks.
