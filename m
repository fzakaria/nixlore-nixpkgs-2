From: "dottedmag" <dottedmag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcrypt.so.1: support newer hash types via libxcrypt
Date: Mon, 08 Feb 2021 08:17:41 +0000
Message-ID: <112371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112371
X-GitHub-Login: dottedmag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more "intent to implement" rather than a bug report.

**Describe the bug**

glibc's libcrypt implementation supports a narrow range of hashes, and none of modern RAM-heavy ones.

glibc maintaines [would like to spin this library off into a separate project](https://sourceware.org/git/?p=glibc.git;a=blob;f=NEWS;h=1ca12bc1a2f5e5a56ec5f38e623e269dd9f4f32e;hb=HEAD#l1462) and [drop libcrypt from the glibc altogether](https://sourceware.org/legacy-ml/libc-alpha/2017-08/msg01257.html).

Some distributions have already switched to API- and ABI-compatible [libxcrypt](https://github.com/besser82/libxcrypt/):
* [Fedora](https://fedoraproject.org/wiki/Changes/Replace_glibc_libcrypt_with_libxcrypt)
* [Arch](https://archlinux.org/todo/libxcrypt-rebuild/)

**Expected behaviour**

All packages that use `libcrypt.so.1` can use strong hash types.

**Action plan**

- [x] Package `libxcrypt`.
- [ ] Add a flag `withLibcrypt` (defaults to true) to `glibc` package that disables building and installing `libcrypt.so.1` and `crypt.h` if set to false.
- [ ] One-by-one update packages that expect `libcrypt.so.1` in `glibc` by giving them a flag `useGlibcLibcrypt` (defaults to true).
- [ ] Add a global setting `useGlibcLibcrypt` (defaults to true), and disable `withLibgcrypt` in `glibc` and `useGlibcLibgcrypt` in other packages it is set to false.
- [ ] Wait until the dust settles.
- [ ] Switch `useGibcLibcrypt` to default to false.
- [ ] Wait until the dust settles.
- [ ] Remove `withLibcrypt`, `useGlibcLibcrypt` from packages, make `useGlibcLibcrypt` no-op.

**Known issues**

I have stumbled upon the following problems while doing a PoC on the packages I regularly use (not the whole archive):
- [ ] I have no idea how to make the global flag be respected
- [x] ppp expects and checks `libcrypt` in `glibc`

**Affected packages**

Normally it would be easy to do a reverse-dependency search to see what relies on a particular library. However with a library bundled in `glibc` the tree of reverse dependencies is not particularly useful.

I have `grep`ed the whole `nixos-unstable` and manually processed the results. Attached is the list of
- Packages with files that link to `libcrypt.so.1` and actually use symbols from them (`+++`)
- Packages with files that link to `libcrypt.so.1`, but don't actually use any symbols (`???`)
- Packages with files that mention `libcrypt.so.1`, but don't link to it (mostly text) (`XXX`).

This is a very rough list, the only way to get a definite list is by rebuilding the archive, however it should suffice as a starting point.

[libcrypt-users.txt](https://github.com/NixOS/nixpkgs/files/5942116/libcrypt-users.txt)

**Notify maintainers**
@edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112371
