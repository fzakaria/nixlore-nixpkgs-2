From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 300x regression in binutils `strip` performance
Date: Tue, 06 Jul 2021 19:46:07 +0000
Message-ID: <129467.c875034691@nixpkgs.nixlore.dev>
In-Reply-To: <129467@nixpkgs.nixlore.dev>
References: <129467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129467#issuecomment-875034691
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Bisecting on the `binutils` git repo

Unfortunately building `binutils` from git is convoluted. The build system doesn't really work as described in their `README`; it is [known for 2 years](https://sourceware.org/bugzilla/show_bug.cgi?id=24729) but apparently not addressed or communicated in the `README`. That's unfortunate, given how important `binutils` is.

Only out-of-tree builds work (see below), and those also don't make it possible to build only the `binutils` part of the repo.

You first have to run `./configure && make` in the top of the repo, which will compile all of of the software in there (not only `binutils`, but also `gdb` and many other tools), and will often fail to compile (at least on the commit range I had to bisect).
I got by by just `timeout 60` on that build, and it would have built `binutils/strip-new` so I could test with that.

### Bisection

Initial setup:
```sh
git clone git://sourceware.org/git/binutils-gdb.git
mkdir binutils-build
cd binutils-build
```
Manual bisection iteration:
```sh
../binutils-gdb/configure && timeout 60 make -j48
cd binutils
# Ensure `./strip-new` exists, otherwise `cd .. && make` some more.
cp ~/test.a.orig test.a && timeout 2 ./strip-new test.a
echo $?
# Depending on the outcome:
(cd ../../binutils-gdb && git bisect good) # or 'bad'
cd ..
rm -rf *
```
Result:
```
a8e14f4cc2badfcf959f5e2cc57a941dc43f72d4 is the first bad commit
commit a8e14f4cc2badfcf959f5e2cc57a941dc43f72d4
Author: Nick Clifton <nickc@redhat.com>
Date:   Thu Mar 5 15:47:15 2020 +0000

    Add support for ELF files which contain multiple reloc sections which all target the same section.
```
Log:
```sh
# git bisect log
git bisect start
# bad: [7e46a74aa3713c563940960e361e08defda019c2] 2.35.1 point release
git bisect bad 7e46a74aa3713c563940960e361e08defda019c2
# good: [d7f734bc7e9e5fb6c33b433973b57e1eed3a7e9f] Set version to 2.34, turn off development, add changelog entries
git bisect good d7f734bc7e9e5fb6c33b433973b57e1eed3a7e9f
# good: [ae77468624a91ca149c470962c9234109c8ca105] Add markers for 2.34 branch to the NEWS files and ChangeLogs.
git bisect good ae77468624a91ca149c470962c9234109c8ca105
# bad: [95a515681272fa3a79624279c1579cce14ad61c0] Unify the behaviour of ld.bfd and ld.gold with respect to warning about unresolved symbol references.  (PR 24613)
git bisect bad 95a515681272fa3a79624279c1579cce14ad61c0
# good: [5e5d66b6a46c7b0353308bfb508b96a59f1addbf] gdb/fortran: Fix printing of logical true values for Flang
git bisect good 5e5d66b6a46c7b0353308bfb508b96a59f1addbf
# bad: [fe26d3a34a223a86fddb59ed70a621a13940a088] Make dwarf2_evaluate_property parameter const
git bisect bad fe26d3a34a223a86fddb59ed70a621a13940a088
# bad: [4dba70eee1fadcb3c1bb50ba17e0fe3512c84180] Two simple uses of value_print_scalar_formatted
git bisect bad 4dba70eee1fadcb3c1bb50ba17e0fe3512c84180
# bad: [1c33af7764d9f4eabc02e0f6f6df99917fbce0a6] [gdb] Fix segv in "maint print symbols" for ada exec
git bisect bad 1c33af7764d9f4eabc02e0f6f6df99917fbce0a6
# bad: [4ed21b58d4b8331806b9e88da18898235942f425] x86: replace NoRex64 on VEX-encoded insns
git bisect bad 4ed21b58d4b8331806b9e88da18898235942f425
# good: [be1e3d3eab0af2a140463757a1ba3977167551af] Introduce objfile::intern
git bisect good be1e3d3eab0af2a140463757a1ba3977167551af
# bad: [a8e14f4cc2badfcf959f5e2cc57a941dc43f72d4] Add support for ELF files which contain multiple reloc sections which all target the same section.
git bisect bad a8e14f4cc2badfcf959f5e2cc57a941dc43f72d4
# good: [dee35d026c92b4054a90d655324dc90b4ea6cbfc] RISC-V: Support assembler modifier %got_pcrel_hi.
git bisect good dee35d026c92b4054a90d655324dc90b4ea6cbfc
# good: [50a3cc5d71012a18f53f099cc18b7fa073cd83bd] [gdb/testsuite] Update maint.exp for string cache
git bisect good 50a3cc5d71012a18f53f099cc18b7fa073cd83bd
# good: [842806cb6f1c321666dd086a79a0fdfbd35497ed] gdb, gdbserver, gdbsupport: add .gitattributes files
git bisect good 842806cb6f1c321666dd086a79a0fdfbd35497ed
# first bad commit: [a8e14f4cc2badfcf959f5e2cc57a941dc43f72d4] Add support for ELF files which contain multiple reloc sections which all target the same section.
```
### Related issue

Googling for the offending git commit `a8e14f4cc2badfcf959f5e2cc57a941dc43f72d4`, I immediately found https://sourceware.org/bugzilla/show_bug.cgi?id=26406:

> Extreme assembling time regression with 2.35 and master

where the same commit was found to introduce an `as` regression [because](https://sourceware.org/bugzilla/show_bug.cgi?id=26406#c1):

> We're quadratic in number of sections.

However, the [fix](https://sourceware.org/bugzilla/show_bug.cgi?id=26406#c8) for that `as` slowdown is already in `tags/binutils-2_35_1`, so it doesn't seem to help with our `strip` slowness.
