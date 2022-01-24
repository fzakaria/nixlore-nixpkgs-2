From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.24.0 -> 0.24.1
Date: Mon, 24 Jan 2022 16:53:13 +0000
Message-ID: <155523.c1020311578@nixpkgs.nixlore.dev>
In-Reply-To: <155523@nixpkgs.nixlore.dev>
References: <155523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155523#issuecomment-1020311578
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran:
```session
$ NIXPKGS_ALLOW_UNFREE=1 nixpkgs-review pr --eval local -p p11-kit -p flatpak -p gnome.gnome-keyring -p gcr -p glib-networking -p gnutls -p libgdata -p nss -p sssd -p tlspool -p eid-mw 155523
```
That rebuilt a lot of things including `webkitgtk` which depends on p11-kit but wasn't on my shortlist of direct reverse-deps in the first place.

Result of `nixpkgs-review pr 155523` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- flatpak

  9 packages built:

- eid-mw
- gcr
- glib-networking
- gnome.gnome-keyring
- gnutls
- libgdata
- nss
- p11-kit
- sssd

---

Strange failure on flatpak:
```session
builder for '/nix/store/jfxp22sg9j50adjdqxg0bfrvxw3ihb2c-flatpak-1.12.2.drv' failed with exit code 2; last 10 log lines:
    GEN      common/flatpak-document-dbus-generated.c
    GEN      common/flatpak-dbus-generated.c
    GEN      common/flatpak-variant-private.h
  mkdir -p ./app
    GEN      app/flatpak-permission-dbus-generated.c
  mkdir -p ./portal
    GEN      portal/flatpak-permission-dbus.c
  Parse error: Expected end of text, found 'type'  (at char 218), (line:12, col:1)
  make: *** [Makefile:7693: common/flatpak-variant-private.h] Error 1
  make: *** Waiting for unfinished jobs....
```
