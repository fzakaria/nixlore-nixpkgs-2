From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Mon, 13 Sep 2021 07:46:08 +0000
Message-ID: <137247.c917928992@nixpkgs.nixlore.dev>
In-Reply-To: <137247@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#issuecomment-917928992
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had a chance to test on darwin, here are the problems.

- `which: no binarycreator` I am not sure where binarycreator is supposed to be found. I think it's just a matter of doing a substitution, but don't know where the package bin is supposed to be
- `iproute2` and `iptables` are packages specific to linux, so their substitution needs to be conditional on linux.
- missing debug libs
```
clang-7: error: no such file or directory: '/nix/store/xigx8vghkn27ykhm4gw7dyfkvvfw1kw0-qtbase-5.12.10/lib
/libQt5Widgets_debug.dylib'
clang-7: error: no such file or directory: '/nix/store/i3ff2saa275pvcrz57gr4q0dz371czm5-qtdeclarative-5.12
.10/lib/libQt5Quick_debug.dylib'
clang-7: error: no such file or directory: '/nix/store/xigx8vghkn27ykhm4gw7dyfkvvfw1kw0-qtbase-5.12.10/lib
/libQt5Gui_debug.dylib'
clang-7: error: no such file or directory: '/nix/store/i3ff2saa275pvcrz57gr4q0dz371czm5-qtdeclarative-5.12
.10/lib/libQt5Qml_debug.dylib'
clang-7: error: no such file or directory: '/nix/store/xigx8vghkn27ykhm4gw7dyfkvvfw1kw0-qtbase-5.12.10/lib
/libQt5Network_debug.dylib'
clang-7: error: no such file or directory: '/nix/store/xigx8vghkn27ykhm4gw7dyfkvvfw1kw0-qtbase-5.12.10/lib
/libQt5Core_debug.dylib'
```
I'm not sure how to include those debug libs, I've tried adding `qtbase.dev` and `qtdeclarative.dev` in buildInputs but it didn't change anything.
- There are some missing symbols
```
Undefined symbols for architecture x86_64:
  "_CFArrayGetCount", referenced from:
      _crypto/x509/internal/macos.x509_CFArrayGetCount_trampoline in libgoshim.a(go.o)
  "_CFArrayGetValueAtIndex", referenced from:
      _crypto/x509/internal/macos.x509_CFArrayGetValueAtIndex_trampoline in libgoshim.a(go.o)
  "_CFDataGetBytePtr", referenced from:
      _crypto/x509/internal/macos.x509_CFDataGetBytePtr_trampoline in libgoshim.a(go.o)
  "_CFDataGetLength", referenced from:
      _crypto/x509/internal/macos.x509_CFDataGetLength_trampoline in libgoshim.a(go.o)
  "_CFDictionaryGetValueIfPresent", referenced from:
      _crypto/x509/internal/macos.x509_CFDictionaryGetValueIfPresent_trampoline in libgoshim.a(go.o)
  "_CFEqual", referenced from:
      _crypto/x509/internal/macos.x509_CFEqual_trampoline in libgoshim.a(go.o)
  "_CFNumberGetValue", referenced from:
      _crypto/x509/internal/macos.x509_CFNumberGetValue_trampoline in libgoshim.a(go.o)
  "_CFRelease", referenced from:
      _crypto/x509/internal/macos.x509_CFRelease_trampoline in libgoshim.a(go.o)
  "_CFStringCreateWithBytes", referenced from:
      _crypto/x509/internal/macos.x509_CFStringCreateWithBytes_trampoline in libgoshim.a(go.o)
ld: symbol(s) not found for architecture x86_64
```
those are in the CoreFoundation framework, it seems though that a new flag needs to passed to clang. Is the right way to set the `NIX_LDFLAGS` variables ? I'm not sure. The flag I want to pass is `-framework CoreFoundation`.

I have time to test this everyday if needed. I realise though that you might want to split darwin support in a separate PR, if you would rather do that, I understand.
