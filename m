From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elfutils no longer cross-compiles (target: aarch64-linux, buildHost: x86_64-linux)
Date: Fri, 08 Apr 2022 07:09:09 +0000
Message-ID: <167831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167831
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
# snip ...
checking lex library... none needed
checking whether yytext is a pointer... no
checking for aarch64-unknown-linux-gnu-ar... aarch64-unknown-linux-gnu-ar
checking the archiver (aarch64-unknown-linux-gnu-ar) interface... ar
checking for aarch64-unknown-linux-gnu-readelf... aarch64-unknown-linux-gnu-readelf
checking for aarch64-unknown-linux-gnu-nm... aarch64-unknown-linux-gnu-nm
checking whether gcc supports __attribute__((visibility()))... yes
checking whether gcc supports __attribute__((gcc_struct))... no
checking whether gcc supports -fPIC... yes
checking whether gcc supports -fPIE... yes
checking whether gcc supports -Wl,-z,defs... yes
checking whether the compiler generates build-ids... no
configure: WARNING: compiler doesn't generate build-id by default
checking whether gcc supports -Wl,-z,relro... yes
checking for __thread support... yes
checking whether gcc provides stdatomic.h... yes
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking whether fts.h is bad when included (with LFS)... no
checking whether to add -D_FORTIFY_SOURCE=2 to CFLAGS... yes
checking for library containing gzdirect... no
configure: error: zlib not found but is required

```

This is despite the fact that `zlib` is listed as a `buildInput`:

https://github.com/NixOS/nixpkgs/blob/b63eab19daa7ec26fc1b040f610b4af06d84b232/pkgs/development/tools/misc/elfutils/default.nix#L49-L61

This is unfortunate because it effectively blocks being able to cross-compile mobile-nixos boot images.

Unfortunately, I don't have a lot of experience with cross-compiling to know... where to really look? or what to try. Any tips appreciated! Cheers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167831
