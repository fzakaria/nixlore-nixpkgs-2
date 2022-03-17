From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin segmentation fault
Date: Thu, 17 Mar 2022 02:13:40 +0000
Message-ID: <146401.c1069863364@nixpkgs.nixlore.dev>
In-Reply-To: <146401@nixpkgs.nixlore.dev>
References: <146401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146401#issuecomment-1069863364
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note, if `firefox` has had a run previously then `tor-browser` also seems to work.

Steps:
 1. `nix-shell -p firefox --command firefox`
 2. close Firefox
 3. `tor-browser`
 4. rejoice 🎉

This is obviously less than ideal, but it might mean we just have to bootstrap the Firefox profile. Haven't done much investigation

**edit:**

Just a follow-up, an initial run without hardening also works

`tor-init.sh`
```bash
#!/usr/bin/env bash
bash <(patch -f -o - $(readlink -f $(which tor-browser)) ./browser.patch)
````

`browser.patch`
```diff
81c81
< exec env -i   LD_PRELOAD=/nix/store/q6rhylwjc1zmy9lbl3a803w0s4nw6hdf-graphene-hardened-malloc-8/lib/libhardened_malloc.so     TZ=":"   TZDIR="${TZDIR:-}"   LOCALE_ARCHIVE="$LOCALE_ARCHIVE"     TMPDIR="${TMPDIR:-/tmp}"   HOME="$HOME"   XAUTHORITY="${XAUTHORITY:-$HOME/.Xauthority}"   DISPLAY="$DISPLAY"   DBUS_SESSION_BUS_ADDRESS="${DBUS_SESSION_BUS_ADDRESS:-unix:path=$XDG_RUNTIME_DIR/bus}" \
---
> exec env -i TZ=":"   TZDIR="${TZDIR:-}"   LOCALE_ARCHIVE="$LOCALE_ARCHIVE"     TMPDIR="${TMPDIR:-/tmp}"   HOME="$HOME"   XAUTHORITY="${XAUTHORITY:-$HOME/.Xauthority}"   DISPLAY="$DISPLAY"   DBUS_SESSION_BUS_ADDRESS="${DBUS_SESSION_BUS_ADDRESS:-unix:path=$XDG_RUNTIME_DIR/bus}" \
```
Close and open normally, then things seem to work.
