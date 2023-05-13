From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dovecot(v 2.3.20): flaky tests
Date: Sat, 13 May 2023 14:56:42 +0000
Message-ID: <231525.c1546675020@nixpkgs.nixlore.dev>
In-Reply-To: <231525@nixpkgs.nixlore.dev>
References: <231525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231525#issuecomment-1546675020
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Build Results

So: I've built plain dovecot 6 times and `withPgSQL` dovecot 3 times:

# Plain

Unfortunately I've not used the exact same command, but I checked my flake registry: the first three runs refer to nixpkgs revision 897876e4c484f1e8f92009fd11b7d988a121a4e7, which is older than the latest change to dovecot.
```sh
user$ nix build --rebuild "nixpkgs-unstable#dovecot"
user$ nix build --rebuild "nixpkgs-unstable#dovecot"
user$ nix build --rebuild "nixpkgs-unstable#dovecot"
user$ nix build --impure -I nixpkgs=https://github.com/NixOs/nixpkgs/archive/nixos-unstable.tar.gz --expr 'with import <nixpkgs> {}; dovecot' --rebuild
user$ nix build --impure -I nixpkgs=https://github.com/NixOs/nixpkgs/archive/nixos-unstable.tar.gz --expr 'with import <nixpkgs> {}; dovecot' --rebuild
error: builder for '/nix/store/zsmafcbdpyshhp9k4j5xzc9mj8dx33a0-dovecot-2.3.20.drv' failed with exit code 2;
       last 10 log lines:
       > MAIL broken path ..................................................... : ok
       > Bad pipelined MAIL ................................................... : ok
       > 5 / 111 tests failed
       > make[3]: *** [Makefile:1346: check-local] Error 1
       > make[3]: Leaving directory '/build/dovecot-2.3.20/src/lib-smtp'
       > make[2]: *** [Makefile:1134: check-am] Error 2
       > make[2]: Leaving directory '/build/dovecot-2.3.20/src/lib-smtp'
       > make[1]: *** [Makefile:573: check-recursive] Error 1
       > make[1]: Leaving directory '/build/dovecot-2.3.20/src'
       > make: *** [Makefile:702: check-recursive] Error 1
       For full logs, run 'nix log /nix/store/zsmafcbdpyshhp9k4j5xzc9mj8dx33a0-dovecot-2.3.20.drv'.
user$ nix build --impure -I nixpkgs=https://github.com/NixOs/nixpkgs/archive/nixos-unstable.tar.gz --expr 'with import <nixpkgs> {}; dovecot' --rebuild
error: derivation '/nix/store/zsmafcbdpyshhp9k4j5xzc9mj8dx33a0-dovecot-2.3.20.drv' may not be deterministic: output '/nix/store/xs02ha3aql8r3c1i8giian16m8bj6rjb-dovecot-2.3.20' differs
```
# withPgSQL
```sh
user$ nix build --impure -I nixpkgs=https://github.com/NixOs/nixpkgs/archive/nixos-unstable.tar.gz --expr 'with import <nixpkgs> {}; dovecot.override { withPgSQL = true; }' --rebuild
error: derivation '/nix/store/ps00mmz9radvn6xcfkdfq21r5rbisp0f-dovecot-2.3.20.drv' may not be deterministic: output '/nix/store/5c90zv29s8flx0rczfzbchimk4blmzgq-dovecot-2.3.20' differs
user$ nix build --impure -I nixpkgs=https://github.com/NixOs/nixpkgs/archive/nixos-unstable.tar.gz --expr 'with import <nixpkgs> {}; dovecot.override { withPgSQL = true; }' --rebuild
error: builder for '/nix/store/ps00mmz9radvn6xcfkdfq21r5rbisp0f-dovecot-2.3.20.drv' failed with exit code 2;
       last 10 log lines:
       > MAIL broken path ..................................................... : ok
       > Bad pipelined MAIL ................................................... : ok
       > 3 / 111 tests failed
       > make[3]: *** [Makefile:1346: check-local] Error 1
       > make[3]: Leaving directory '/build/dovecot-2.3.20/src/lib-smtp'
       > make[2]: *** [Makefile:1134: check-am] Error 2
       > make[2]: Leaving directory '/build/dovecot-2.3.20/src/lib-smtp'
       > make[1]: *** [Makefile:573: check-recursive] Error 1
       > make[1]: Leaving directory '/build/dovecot-2.3.20/src'
       > make: *** [Makefile:702: check-recursive] Error 1
       For full logs, run 'nix log /nix/store/ps00mmz9radvn6xcfkdfq21r5rbisp0f-dovecot-2.3.20.drv'.
user$ nix build --impure -I nixpkgs=https://github.com/NixOs/nixpkgs/archive/nixos-unstable.tar.gz --expr 'with import <nixpkgs> {}; dovecot.override { withPgSQL = true; }' --rebuild
error: derivation '/nix/store/ps00mmz9radvn6xcfkdfq21r5rbisp0f-dovecot-2.3.20.drv' may not be deterministic: output '/nix/store/5c90zv29s8flx0rczfzbchimk4blmzgq-dovecot-2.3.20' differs
```# Thoughts

- `withPgSQL` seems to make the problems
- it might also be related to a recent change in nixpkgs, since the first 3 builds using a slightly older nixpkgs (2023-05-06)
- the problem might still be related to my hardware only

How do I best proceed from here?

<hr>

Edit: Results for `withPgSQL` with the older revision (now that I have them, I'm afraid they're quite useless):
```sh
user$ nix build --rebuild --impure -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/897876e4c484f1e8f92009fd11b7d988a121a4e7.tar.gz --expr 'with import <nixpkgs> {}; dovecot.override { withPgSQL = true; }'
error: builder for '/nix/store/ps00mmz9radvn6xcfkdfq21r5rbisp0f-dovecot-2.3.20.drv' failed with exit code 2;
       last 10 log lines:
       > MAIL broken path ..................................................... : ok
       > Bad pipelined MAIL ................................................... : ok
       > 3 / 111 tests failed
       > make[3]: *** [Makefile:1346: check-local] Error 1
       > make[3]: Leaving directory '/build/dovecot-2.3.20/src/lib-smtp'
       > make[2]: *** [Makefile:1134: check-am] Error 2
       > make[2]: Leaving directory '/build/dovecot-2.3.20/src/lib-smtp'
       > make[1]: *** [Makefile:573: check-recursive] Error 1
       > make[1]: Leaving directory '/build/dovecot-2.3.20/src'
       > make: *** [Makefile:702: check-recursive] Error 1
       For full logs, run 'nix log /nix/store/ps00mmz9radvn6xcfkdfq21r5rbisp0f-dovecot-2.3.20.drv'.
user$ nix build --rebuild --impure -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/897876e4c484f1e8f92009fd11b7d988a121a4e7.tar.gz --expr 'with import <nixpkgs> {}; dovecot.override { withPgSQL = true; }'
user$ nix build --rebuild --impure -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/897876e4c484f1e8f92009fd11b7d988a121a4e7.tar.gz --expr 'with import <nixpkgs> {}; dovecot.override { withPgSQL = true; }'
error: builder for '/nix/store/ps00mmz9radvn6xcfkdfq21r5rbisp0f-dovecot-2.3.20.drv' failed with exit code 2;
       last 10 log lines:
       > MAIL broken path ..................................................... : ok
       > Bad pipelined MAIL ................................................... : ok
       > 3 / 111 tests failed
       > make[3]: *** [Makefile:1346: check-local] Error 1
       > make[3]: Leaving directory '/build/dovecot-2.3.20/src/lib-smtp'
       > make[2]: *** [Makefile:1134: check-am] Error 2
       > make[2]: Leaving directory '/build/dovecot-2.3.20/src/lib-smtp'
       > make[1]: *** [Makefile:573: check-recursive] Error 1
       > make[1]: Leaving directory '/build/dovecot-2.3.20/src'
       > make: *** [Makefile:702: check-recursive] Error 1
       For full logs, run 'nix log /nix/store/ps00mmz9radvn6xcfkdfq21r5rbisp0f-dovecot-2.3.20.drv'.
```
