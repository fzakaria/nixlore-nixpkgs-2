From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_appstream:_0.14.4_=E2=86=92_0.15.2?=
Date: Fri, 25 Feb 2022 15:45:22 +0000
Message-ID: <161837.c1050966699@nixpkgs.nixlore.dev>
In-Reply-To: <161837@nixpkgs.nixlore.dev>
References: <161837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161837#issuecomment-1050966699
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the next darwin build failure happens on `libsForQt5.appstream-qt` :crying_cat_face: 

And this is a regression https://hydra.nixos.org/job/nixpkgs/trunk/libsForQt5.appstream-qt.x86_64-darwin

```
[142/200] Generating 'qt/libAppStreamQt.2.dylib.p/moc_component.cpp'.
FAILED: qt/libAppStreamQt.2.dylib.p/moc_component.cpp
/nix/store/i4kaf244dpjd9njyssr3yhm1fjsp44i2-qtbase-5.12.10-dev/bin/moc ../qt/component.h -o qt/libAppStreamQt.2.dylib.p/moc_component.cpp
../qt/component.h:93: Parse error at "UrlTranslate"
ninja: build stopped: subcommand failed.
builder for '/nix/store/d552f1aasdh25gc560njqjlw60wdr5z7-appstream-qt-0.15.2.drv' failed with exit code 1
error: build of '/nix/store/d552f1aasdh25gc560njqjlw60wdr5z7-appstream-qt-0.15.2.drv' failed
```

https://github.com/ximion/appstream/blob/v0.15.2/qt/component.h#L93

@ofborg build libsForQt5.appstream-qt
@ofborg build appstream

---

Going to try patch it out
