From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: wrap TOOL and ${targetPrefix}-TOOL if both exist
Date: Sat, 16 Jul 2022 17:04:40 +0000
Message-ID: <181724.c1186241051@nixpkgs.nixlore.dev>
In-Reply-To: <181724@nixpkgs.nixlore.dev>
References: <181724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181724#issuecomment-1186241051
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to draft for now. cross-LLVM case uncovered some `meson` failure I don't quite understand:

```
$ nix build -L -f. pkgsLLVM.xorg.xorgproto

xorgproto-x86_64-unknown-linux-gnu> unpacking sources
xorgproto-x86_64-unknown-linux-gnu> unpacking source archive /nix/store/hpkjm7ljp5hxvy01clhw3p4hbjf41hqy-xorgproto-2021.5.tar.bz2
xorgproto-x86_64-unknown-linux-gnu> source root is xorgproto-2021.5
xorgproto-x86_64-unknown-linux-gnu> setting SOURCE_DATE_EPOCH to timestamp 1631721475 of file xorgproto-2021.5/test-driver
xorgproto-x86_64-unknown-linux-gnu> patching sources
xorgproto-x86_64-unknown-linux-gnu> configuring
xorgproto-x86_64-unknown-linux-gnu> meson flags: --buildtype=plain         --libdir=/nix/store/flm7h4nsbng4qqmzkdapllxjzjkp991n-xorgproto-x86_64-unknown-linux-gnu-2021.5/lib --libexecdir=/nix/store/flm7h4nsbng4qqmzkdapllxjzjkp991n-xorgproto-x86_64-unknown-linux-gnu-2021.5/libexec         --bindir=/nix/store/flm7h4nsbng4qqmzkdapllxjzjkp991n-xorgproto-x86_64-unknown-linux-gnu-2021.5/bin --sbindir=/nix/store/flm7h4nsbng4qqmzkdapllxjzjkp991n-xorgproto-x86_64-unknown-linux-gnu-2021.5/sbin         --includedir=/nix/store/flm7h4nsbng4qqmzkdapllxjzjkp991n-xorgproto-x86_64-unknown-linux-gnu-2021.5/include         --mandir=/nix/store/flm7h4nsbng4qqmzkdapllxjzjkp991n-xorgproto-x86_64-unknown-linux-gnu-2021.5/share/man --infodir=/nix/store/flm7h4nsbng4qqmzkdapllxjzjkp991n-xorgproto-x86_64-unknown-linux-gnu-2021.5/share/info         --localedir=/nix/store/flm7h4nsbng4qqmzkdapllxjzjkp991n-xorgproto-x86_64-unknown-linux-gnu-2021.5/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/flm7h4nsbng4qqmzkdapllxjzjkp991n-xorgproto-x86_64-unknown-linux-gnu-2021.5 --cross-file=/nix/store/093qxaclmqgya1mfwip3qy3hv8lkqgbl-cross-file.conf -Dlegacy=true
xorgproto-x86_64-unknown-linux-gnu> The Meson build system
xorgproto-x86_64-unknown-linux-gnu> Version: 0.61.2
xorgproto-x86_64-unknown-linux-gnu> Source dir: /build/xorgproto-2021.5
xorgproto-x86_64-unknown-linux-gnu> Build dir: /build/xorgproto-2021.5/build
xorgproto-x86_64-unknown-linux-gnu> Build type: cross build
xorgproto-x86_64-unknown-linux-gnu> Project name: xorgproto
xorgproto-x86_64-unknown-linux-gnu> Project version: 2021.5
xorgproto-x86_64-unknown-linux-gnu> C compiler for the host machine: x86_64-unknown-linux-gnu-clang (clang 13.0.1 "clang version 13.0.1")
xorgproto-x86_64-unknown-linux-gnu> C linker for the host machine: x86_64-unknown-linux-gnu-clang ld.lld 13.0.1
xorgproto-x86_64-unknown-linux-gnu> C compiler for the build machine: clang (clang 13.0.1 "clang version 13.0.1")
xorgproto-x86_64-unknown-linux-gnu> C linker for the build machine: clang ld.lld 13.0.1
xorgproto-x86_64-unknown-linux-gnu> meson.build:22:0: ERROR: Unknown linker(s): [['llvm-ar'], ['ar'], ['gar']]
xorgproto-x86_64-unknown-linux-gnu> The following exception(s) were encountered:
xorgproto-x86_64-unknown-linux-gnu> Running "llvm-ar --version" gave "[Errno 2] No such file or directory: 'llvm-ar'"
xorgproto-x86_64-unknown-linux-gnu> Running "ar --version" gave "[Errno 2] No such file or directory: 'ar'"
xorgproto-x86_64-unknown-linux-gnu> Running "gar --version" gave "[Errno 2] No such file or directory: 'gar'"
xorgproto-x86_64-unknown-linux-gnu> A full log can be found at /build/xorgproto-2021.5/build/meson-logs/meson-log.txt
```
