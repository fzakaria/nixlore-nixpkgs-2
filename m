From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: accept *-unknown-elf triples
Date: Sun, 07 May 2023 09:00:46 +0000
Message-ID: <230160.c1537363490@nixpkgs.nixlore.dev>
In-Reply-To: <230160@nixpkgs.nixlore.dev>
References: <230160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230160#issuecomment-1537363490
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thank you for noticing this -- it definitely needs to be fixed, we should be accepting `*-unknown-elf`.

However this PR has other effects that I'm still trying to understand.  For example, it changes the canonicalization of certain triples, like `riscv64-none-wasi`:

```
$ /nix/store/b1ch29sg88jggcgs9j1cbb5j2bj62vf7-source/config.sub riscv64-none-wasi
riscv64-none-wasi
$ nix eval --json --impure --expr 'with import ./lib; (systems.elaborate "riscv64-none-wasi").config'
"riscv64-unknown-wasi"
```

I would like to add a regression test suite to `lib/tests/` that verifies that we're parsing triples the same way `gnu-config` does, except in those cases where we've consciously decided not to (for example `ghcjs`).  I made one when I wrote https://github.com/NixOS/nixpkgs/pull/180964 except that it checked against the previous behavior of the function rather than against `gnu-config`-plus-deliberate-exceptions.

Can this PR wait until after I have a chance to add that?

If not, a safe temporary fix might be to just kludge a special case `if .. then .. else` in at the top of the `3=` attrval that checks for this one condition (`*-unknown-elf`) so we know that nothing else is affected.

Once I have the regression tests working it will be a lot easier to finish cleaning up the mess here (thank you for starting that process!) without having to worry about unexpected effects.
