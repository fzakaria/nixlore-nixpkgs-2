From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsForQt5*: bad interaction with nativeBuildInputs
Date: Wed, 23 Sep 2020 08:13:49 +0000
Message-ID: <98542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98542
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_I haven't looked into details, at least for now._

I noticed that after #97524 `kdiff3` started failing to build:
```
kparts-5.73.0/lib/libKF5Parts.so.5.73.0: undefined reference to `qt_version_tag@Qt_5.14'
```
which was weird.  Modifying kdiff3 expression not to use `nativeBuildInputs` works around the problem, so apparently there's some bad interaction between `libsForQt5*.callPackage` and native mechanism.  It's well possible that the issue is more general than just Qt.

/cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98542
