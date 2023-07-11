From: "gotlougit" <gotlougit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrap mold inside script so dynamic linking works
Date: Tue, 11 Jul 2023 11:25:13 +0000
Message-ID: <242816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242816
X-GitHub-Login: gotlougit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[mold](https://github.com/rui314/mold) is a fast and multi threaded modern linker. We already have it in Nixpkgs, however, unlike `lld`, it has not been wrapped in a package so that it can find the libraries to dynamically link against. Hence, dynamic linking in `mold` in NixOS fails.

This issue is created so that we can wrap mold inside a shell script, like what happens to `lld` when it is installed through `llvmPackages.bintools` or even normal `ld`. I would be open to helping port such a script for `mold`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242816
