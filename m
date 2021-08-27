From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dropbear`: add option to build `scp` utility
Date: Fri, 27 Aug 2021 02:07:41 +0000
Message-ID: <135849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135849
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dropbear` is already packaged, but I needed the following to be able to correctly build the `scp` utility:
```nix
with pkgs;
   (dropbear.overrideAttrs (old: {
      preConfigure = old.preConfigure + ''
        makeFlagsArray=( "$makeFlags" "PROGRAMS=dbclient scp" )
        makeFlags=""
      '';
      CFLAGS = old.CFLAGS + " -DDROPBEAR_PATH_SSH_PROGRAM=\\\"${placeholder "out"}/bin/dbclient\\\"";
    }))
```
I would propose adding an option `withSCP ? false`, which adds `scp` to the default `PROGRAMS` list `dropbear dbclient dropbearkey dropbearconvert`, and also modifies `CFLAGS` to include the fix of `DROPBEAR_PATH_SSH_PROGRAM`. It might be a good idea to also mark `dropbear` as `lowPrio` to prevent accidental conflicts with `openssh`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135849
