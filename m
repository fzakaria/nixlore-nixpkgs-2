From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ld.gold doesn't understand .note.gnu.property section in crt1.o
Date: Wed, 18 Aug 2021 19:52:33 +0000
Message-ID: <134700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134700
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Presumably since https://github.com/NixOS/nixpkgs/commit/acdcb8566ae560752a8a1ce3aacc617a3da6cdd5, `glibc`'s `crt1.o` makes use of the new `.note.gnu.property` section which our binutils 2.35 `ld.gold` doesn't understand, leading to warnings such as this one:
```
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/crt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
```
More context can be found here:

* [Upstream bug report](https://sourceware.org/bugzilla/show_bug.cgi?id=22914)
* [Upstream fix](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=6c04fd9b2fb4396c0189cb414ce598161ac8673e)
* [System V ABI draft for Linux](https://raw.githubusercontent.com/wiki/hjl-tools/linux-abi/linux-abi-draft.pdf) which describes the `.note.gnu.property` section

Since binutils 2.36, `ld.gold` supports the new note section. However we have been hesitant to update binutils so far (since it usually introduces a lot of breakage, e. g. see <https://github.com/NixOS/nixpkgs/pull/129900>).

Open question: Is this a serious problem? Should we apply the patch from 2.36? Should we disable `ld.gold` in the meantime where we use it?

### Steps To Reproduce

Build any haskell package on a platform that supports `ld.gold` (with `--check` if necessary).

### Notify maintainers

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: binutils, haskellPackages
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134700
