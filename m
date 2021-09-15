From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Wed, 15 Sep 2021 19:33:39 +0000
Message-ID: <137247.c920318854@nixpkgs.nixlore.dev>
In-Reply-To: <137247@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#issuecomment-920318854
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have had a chance to test on darwin, here are the problems.
> 
>     * `which: no binarycreator` I am not sure where binarycreator is supposed to be found. I think it's just a matter of doing a substitution, but don't know where the package bin is supposed to be

@happysalada, `binarycreator` is in `qtinstaller`, it raises a warning because the strict `:=` is used instead of the lazy `=` in the `Makefile`, but is only needed by the `installer` target which is not used at this point. As documented in `docs/build-osx.rst`, `installer` is used to build the `.dmg` but I _guess_ that's not Nixpkgs's way to install on `Darwin`.
> 
>     * `iproute2` and `iptables` are packages specific to linux, so their substitution needs to be conditional on linux.

I've guarded uses of `bitmask-root` behind a `stdenv.isLinux` (AFAIU, `pkg/helper` is used on `Windows` and `Darwin`). Thanks!

>     * missing debug libs
> ```
> clang-7: error: no such file or directory: '/nix/store/xigx8vghkn27ykhm4gw7dyfkvvfw1kw0-qtbase-5.12.10/lib
> /libQt5Widgets_debug.dylib'
> clang-7: error: no such file or directory: '/nix/store/i3ff2saa275pvcrz57gr4q0dz371czm5-qtdeclarative-5.12
> .10/lib/libQt5Quick_debug.dylib'
> clang-7: error: no such file or directory: '/nix/store/xigx8vghkn27ykhm4gw7dyfkvvfw1kw0-qtbase-5.12.10/lib
> /libQt5Gui_debug.dylib'
> clang-7: error: no such file or directory: '/nix/store/i3ff2saa275pvcrz57gr4q0dz371czm5-qtdeclarative-5.12
> .10/lib/libQt5Qml_debug.dylib'
> clang-7: error: no such file or directory: '/nix/store/xigx8vghkn27ykhm4gw7dyfkvvfw1kw0-qtbase-5.12.10/lib
> /libQt5Network_debug.dylib'
> clang-7: error: no such file or directory: '/nix/store/xigx8vghkn27ykhm4gw7dyfkvvfw1kw0-qtbase-5.12.10/lib
> /libQt5Core_debug.dylib'
> ```
> 
> I'm not sure how to include those debug libs, I've tried adding `qtbase.dev` and `qtdeclarative.dev` in buildInputs but it didn't change anything.

Hm, I've no idea, sometimes it works better in `nativeBuildInputs`.

>     * There are some missing symbols
> ```
> Undefined symbols for architecture x86_64:
>   "_CFArrayGetCount", referenced from:
>       _crypto/x509/internal/macos.x509_CFArrayGetCount_trampoline in libgoshim.a(go.o)
>   "_CFArrayGetValueAtIndex", referenced from:
>       _crypto/x509/internal/macos.x509_CFArrayGetValueAtIndex_trampoline in libgoshim.a(go.o)
>   "_CFDataGetBytePtr", referenced from:
>       _crypto/x509/internal/macos.x509_CFDataGetBytePtr_trampoline in libgoshim.a(go.o)
>   "_CFDataGetLength", referenced from:
>       _crypto/x509/internal/macos.x509_CFDataGetLength_trampoline in libgoshim.a(go.o)
>   "_CFDictionaryGetValueIfPresent", referenced from:
>       _crypto/x509/internal/macos.x509_CFDictionaryGetValueIfPresent_trampoline in libgoshim.a(go.o)
>   "_CFEqual", referenced from:
>       _crypto/x509/internal/macos.x509_CFEqual_trampoline in libgoshim.a(go.o)
>   "_CFNumberGetValue", referenced from:
>       _crypto/x509/internal/macos.x509_CFNumberGetValue_trampoline in libgoshim.a(go.o)
>   "_CFRelease", referenced from:
>       _crypto/x509/internal/macos.x509_CFRelease_trampoline in libgoshim.a(go.o)
>   "_CFStringCreateWithBytes", referenced from:
>       _crypto/x509/internal/macos.x509_CFStringCreateWithBytes_trampoline in libgoshim.a(go.o)
> ld: symbol(s) not found for architecture x86_64
> ```
> those are in the CoreFoundation framework, it seems though that a new flag needs to passed to clang. Is the right way to set the `NIX_LDFLAGS` variables ? I'm not sure. The flag I want to pass is `-framework CoreFoundation`.

I would try to patch `bitmask.pro` where there's already a `-framework` flag, but this seems very strange that such flag is missing.
But `git grep -i corefoundation` suggests rather to add `CoreFoundation` to `buildInputs`. i've done that and also added `Security` (which appears in `bitmask.pro`).

> I have time to test this everyday if needed. I realise though that you might want to split darwin support in a separate PR, if you would rather do that, I understand.

Since I am unable to develop on Darwin, it would indeed be better for me to pass the relay and let you shepherd `Darwin` support on a following PR. In the meantime I've added what I can to improve the state of this package on `Darwin` based on our discussions here.
