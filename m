From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphicsmagick: convert delegates are broken
Date: Thu, 03 Feb 2022 00:09:15 +0000
Message-ID: <157920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157920
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 nix-shell -I nixpkgs=channel:nixpkgs-unstable -p graphicsmagick --run "gm convert foo.pdf bar.png"
```

fails with

```
gm convert: Unable to access configuration file (delegates.mgk) [No such file or directory].
```

strace log:

```
openat(AT_FDCWD, "/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-graphicsmagick-1.3.36/share/GraphicsMagick-1.3.36/config/delegates.mgk", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-graphicsmagick-1.3.36/lib/GraphicsMagick-1.3.36/config/delegates.mgk", O_RDONLY) = -1 ENOENT (No such file or directory)
```

This is a regression from #125361

Seen on master and 21.11, on macos and linux
cc @risicle @andir

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157920
