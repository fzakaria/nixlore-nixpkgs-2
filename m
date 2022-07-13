From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GnuPG: Tools in $out/libexec inaccessible
Date: Wed, 13 Jul 2022 04:47:13 +0000
Message-ID: <181315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181315
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I don't know if this is a "bug" or what, but the GnuPG derivation produces a bunch of ["Helper Tools"](https://www.gnupg.org/documentation/manuals/gnupg/Helper-Tools.html#Helper-Tools) in the `$out/libexec` directory. These tools can be handy on the command line but they are essential lost because nix never symlinks from `$out/libexec/`

I encountered this when I tried to use `gpg-preset-passphrase` to cache my gpg key passphrase while my session was active.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have GnuPG installed
2. Attempt to use `gpg-preset-passphrase` or similar GnuPG Helper Tool
3. Notice said tool is not available

### Expected behavior
Ideally, GnuPG helper tools should be available to use.

### Notify maintainers
@fpletz
@vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181315
