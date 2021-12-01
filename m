From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh-8.8p1 test failed for Unsafe (group or world writable) directory permissions found: /tmp
Date: Wed, 01 Dec 2021 07:08:17 +0000
Message-ID: <148106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148106
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this error when updating 21.11 ...
make[1]: Entering directory '/tmp/nix-build-openssh-8.8p1.drv-0/openssh-8.8p1/regress'
run test connect.sh ...

WARNING: Unsafe (group or world writable) directory permissions found:
/tmp

These could be abused to locally escalate privileges. If you are
sure that this is not a risk (eg there are no other users), you can
bypass this check by setting TEST_SSH_UNSAFE_PERMISSIONS=1

This account is currently not available.
ssh direct connect failed
This account is currently not available.
ssh proxycommand connect failed
failed simple connect
make[1]: *** [Makefile:219: t-exec] Error 1
make[1]: Leaving directory '/tmp/nix-build-openssh-8.8p1.drv-0/openssh-8.8p1/regress'
make: *** [Makefile:721: t-exec] Error 2
error: builder for '/nix/store/w3kzf98jdnfjzwm7amsk4kqrnf7hydqa-openssh-8.8p1.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/fpi3p3lfp11gyjz90r8zr4kyzxm01vl3-git-2.33.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0y6v862i98l94iqgkcjndy1v6cg8qplw-mdbook-0.4.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dg5z01k269m62adcndlkb277gshnzry1-nix-2.5pre20211126_55275fc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7yf3rbvpiyrmpjg888w2s7mq811hba42-nixos-rebuild.drv' failed to build
building Nix..

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148106
