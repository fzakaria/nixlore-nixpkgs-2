From: "ntonnaett" <ntonnaett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_jacktrip_1.5.3_=E2=86=92_1.10.1?=
Date: Sun, 24 Sep 2023 23:11:30 +0000
Message-ID: <247933.c1732693052@nixpkgs.nixlore.dev>
In-Reply-To: <247933@nixpkgs.nixlore.dev>
References: <247933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247933#issuecomment-1732693052
X-GitHub-Login: ntonnaett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about Nix, but usually pkgconfig has one directory to collect all pc files. If Qt's pc files are not in that default path you have to add that directory to the PKG_CONFIG_PATH env variable or add it to the meson configuration. Something like:

```bash
meson setup builddir
cd builddir
meson configure -Dpkg_config_path=/nix/store/dg22lkxp1jfcyw1i971zlydi87w837ad-qtbase-5.15.9-dev/lib/pkgconfig
```
