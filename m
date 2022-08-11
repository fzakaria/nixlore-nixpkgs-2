From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc 2.6.6 doesn't build on darwin
Date: Thu, 11 Aug 2022 12:12:52 +0000
Message-ID: <172165.c1211907090@nixpkgs.nixlore.dev>
In-Reply-To: <172165@nixpkgs.nixlore.dev>
References: <172165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172165#issuecomment-1211907090
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue though is that `/nix/store/rnhmylhfsznm02w7aprq2l7263i9l1av-keepassxc-2.7.1/Applications/KeePassXC.app/Contents/PlugIns/libkeepassxc-autotype-cocoa.so` somehow became wrapped so can't be loaded anymore.
```
Unable to load auto-type plugin:
'/nix/store/rnhmylhfsznm02w7aprq2l7263i9l1av-keepassxc-2.7.1/Applications/KeePassXC.app/Contents/PlugIns/libkeepassxc-autotype-cocoa.so' is not a valid Mach-O binary (invalid magic 2321202f)
```

```
$ head -n2 /nix/store/rnhmylhfsznm02w7aprq2l7263i9l1av-keepassxc-2.7.1/Applications/KeePassXC.app/Contents/PlugIns/libkeepassxc-autotype-cocoa.so
#! /nix/store/fn6kkg71q3wb6px5n3b89z14rhvii1xn-bash-5.1-p16/bin/bash -e
QT_PLUGIN_PATH=${QT_PLUGIN_PATH:+':'$QT_PLUGIN_PATH':'}
```

Which may be related to the test failure...

Either way, after trying to run the app, the gui just spins with 100% CPU.
The cli part works just fine though.
