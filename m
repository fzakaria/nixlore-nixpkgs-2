From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom (text editor) crashes when attempting to use the open-file dialogue
Date: Wed, 22 Jul 2020 03:13:23 +0000
Message-ID: <93605.c662216833@nixpkgs.nixlore.dev>
In-Reply-To: <93605@nixpkgs.nixlore.dev>
References: <93605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93605#issuecomment-662216833
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace When checking out an older commit of atom I noticed that this crash didn't occur, so I bisected until I found the bad commit: 29fc27b4ac358b5325ad356f90da54adf941e663.

The problem seems to be that `GDK_PIXBUF_MODULE_FILE` and `XDG_DATA_DIRS` is no longer added to the wrapper:
```diff
4,8c4,5
< export PATH='/nix/store/ps7l3f8jhckkn4kir7g6ripbzgfxpvln-gvfs-1.42.2/bin'${PATH:+':'}$PATH
< export GDK_PIXBUF_MODULE_FILE='/nix/store/sz8bysbas5h2j935z9hrgc9v34ng7gic-librsvg-2.46.4/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
< export XDG_DATA_DIRS='/nix/store/ld8dh469ggjahvrjd3kx3s80l50wcksq-gtk+3-3.24.14/share/gsettings-schemas/gtk+3-3.24.14:/nix/store/yk6s86iikfm8rbr0448s3ff54f8rmwzc-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0:/nix/store/ld8dh469ggjahvrjd3kx3s80l50wcksq-gtk+3-3.24.14/share/gsettings-schemas/gtk+3-3.24.14:/nix/store/yk6s86iikfm8rbr0448s3ff54f8rmwzc-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
< export XDG_DATA_DIRS='/nix/store/0lyvfyh69impi9fzkv8wbxw9kgnks64l-atom-1.42.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
< exec -a "$0" "/nix/store/0lyvfyh69impi9fzkv8wbxw9kgnks64l-atom-1.42.0/bin/.apm-wrapped"  "$@"
---
> export PATH='/nix/store/yflcywgcnnkzji221d41f4hm06xd72kn-gvfs-1.42.2/bin'${PATH:+':'}$PATH
> exec -a "$0" "/nix/store/7l81la6j259qa60ijavy8gi2m14l4d9f-atom-1.42.0/bin/.atom-wrapped"  "$@"
```
For some reason it looks like `gappsWrapperArgs` is reset when appended to in the custom `preFixup` phase.
