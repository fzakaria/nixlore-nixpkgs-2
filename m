From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Tue, 22 Feb 2022 03:32:09 +0000
Message-ID: <134917.c1047392564@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-1047392564
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a quick investigation, it looks like the cause is in a [binutils local patch](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=bef9ef8ca0f941d743c77cc55b5fe7985990b2a7) to nm detection in libtool.m4. Which incorrectly concludes that `nm` requires `-B`, which is not correct. This propagates through the configure phase until it causes `$global_symbpol_pipe` to be empty, which then lands up producing an invalid pipeline from `... | $global_symbol_pipe | ...`

The upstream patch attempts to determine if a flag is valid for a given nm by passing the flag and an arbitrary binary to nm, and if the result includes the name of the arbitrary binary as the first line of output, then nm succeeded. However, the patch choses nm itself as the arbitrary binary. So if nm were to print its own path as part of its error message, the check would incorrectly pass. This seems to be the case for binutils and cctools:
```
❯ /nix/store/h19zwlkrp6b0hp3ypbqdcggnyarn3af6-binutils-2.35.2/bin/nm -Z /nix/store/h19zwlkrp6b0hp3ypbqdcggnyarn3af6-binutils-2.35.2/bin/nm 2>&1 | grep -v '^ *$' | sed '1q'
/nix/store/h19zwlkrp6b0hp3ypbqdcggnyarn3af6-binutils-2.35.2/bin/nm: invalid option -- 'Z'

❯ /nix/store/3ibr5yy13sxl2vb5rig8fivj85sqcvf2-cctools-port-949.0.1/bin/nm -Z /nix/store/3ibr5yy13sxl2vb5rig8fivj85sqcvf2-cctools-port-949.0.1/bin/nm 2>&1 | grep -v '^ *$' | sed '1q'
error: /nix/store/3ibr5yy13sxl2vb5rig8fivj85sqcvf2-cctools-port-949.0.1/bin/nm: invalid argument -Z

```
I've pushed a branch which builds on aarch64-darwin and x86_64-darwin (via rosetta): https://github.com/thefloweringash/nixpkgs/commits/binutils-darwin-nm.

---

Actual error
```
./libtool: eval: line 1115: syntax error near unexpected token `|'
./libtool: eval: line 1115: `/nix/store/awr0wcmm1y1risbxjm6zcpihnr0413c0-bootstrap-stage0-clang/bin/nm -B  .libs/libctf_la-ctf-archive.o .libs/libctf_la-ctf-dump.o .libs/libctf_la-ctf-create.o .libs/libctf_la-ctf-decl.o .libs/libctf_la-ctf-error.o .libs/libctf_la-ctf-hash.o .libs/libctf_la-ctf-labels.o .libs/libctf_la-ctf-dedup.o .libs/libctf_la-ctf-link.o .libs/libctf_la-ctf-lookup.o .libs/libctf_la-ctf-open.o .libs/libctf_la-ctf-serialize.o .libs/libctf_la-ctf-sha1.o .libs/libctf_la-ctf-string.o .libs/libctf_la-ctf-subr.o .libs/libctf_la-ctf-types.o .libs/libctf_la-ctf-util.o .libs/libctf_la-ctf-open-bfd.o   |  | /nix/store/awr0wcmm1y1risbxjm6zcpihnr0413c0-bootstrap-stage0-clang/bin/sed 's/.* //' | sort | uniq > .libs/libctf.exp'
```
