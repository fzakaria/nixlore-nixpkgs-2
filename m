From: "noahgaertner" <noahgaertner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GLIBC version mismatch in gambit
Date: Sat, 29 May 2021 23:29:56 +0000
Message-ID: <124909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124909
X-GitHub-Login: noahgaertner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
Gambit loads GLIBC 2.32 in the nixpkg, but a file within requires 2.33.
```
gsc: /nix/store/sbbifs2ykc05inws26203h0xwcadnf0l-glibc-2.32-46/lib/libc.so.6: version `GLIBC_2.33' not found (required by /usr/local/gambit/current/lib/libgambit.so)
```
**To Reproduce**
Steps to reproduce the behavior:
1. Clean install of Ubuntu 21.04 (this was done on a Vultr server, but that shouldn't matter)
2. install nix package manager from script
3. `nix-env -iA nixpkgs.gambit`
4. `gsi` or `gsc`

**Expected behavior**
A clear and concise description of what you expected to happen.
Gambit interpreter (gsi) or gambit compiler (gsc) should actually run.
**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.
Worked fine this morning, but I rebooted the machine (with no changes since install) and it started throwing the error. No clue why, since gambit looks like it was last built 6d ago. Any combination of un/reinstalls of nix, gambit, glibc doesn't do anything.
**Notify maintainers**

@thoughtpolice @fare @7c6f434c

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```

these paths will be fetched (4.51 MiB download, 23.28 MiB unpacked):
  /nix/store/4cbfz95883qj70siyfj0jnal71hdrpsy-bash-interactive-4.4-p23-dev
  /nix/store/4h03bnxv1c21yzl4vff0z8h2gh55k07y-xz-5.2.5-bin
  /nix/store/4w5l0b8x9vfy4zprh07dzx1c5hyp4dw7-bash-interactive-4.4-p23-info
  /nix/store/5ymjz97754jc6alp50cq1i3iv0jbg8b2-bzip2-1.0.6.0.2
  /nix/store/8gglmz7sf4l587n38vh3z7y8h8lflaa3-patch-2.7.6
  /nix/store/9hxb506q8285gckhdacr72qx3zlkxrl6-gzip-1.10
  /nix/store/9m4hy7cy70w6v2rqjmhvd7ympqkj6yxk-ncurses-6.2
  /nix/store/ap2bmhm43v7bz9lbdj61hazh6f4wxx2y-ed-1.17
  /nix/store/fgbzvd4c6nly9m4dpczrxybdpkm8mnk3-bash-interactive-4.4-p23
  /nix/store/frf2p5qmgs88f3c77j3zs92rpylxh84w-diffutils-3.7
  /nix/store/g2fna66r9m081w1h1zj857j06jigx6cq-gnumake-4.3
  /nix/store/hxv5xmxpsbv1xfl4f84d180xyyqp2f6i-bash-interactive-4.4-p23-man
  /nix/store/j1pkn9109012wwi992xnfj53razgbdvm-findutils-4.7.0
  /nix/store/nn70k5w99m6y59ldxlnb1x6j4q8bbjbq-patchelf-0.12
  /nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux
  /nix/store/rc34ffh62g42vavbsiw5aididd1dmwl4-gnutar-1.34
  /nix/store/rdslqn6gj1a27laa1xcn0hm147v5an7z-xz-5.2.5
  /nix/store/rmhwi0jcya8f87gzk2jjdwv4hifmmbb4-nix-info
  /nix/store/s7crpcbda751bx87jyrf989ln8l6vbg3-gnused-4.8
  /nix/store/whb5hb6lb2c5fl911i4yb344xfc5b6dw-bash-interactive-4.4-p23-doc
  /nix/store/wqgk4p3hch2mz8yl7giy4dm0yk3n89gf-bzip2-1.0.6.0.2-bin
  /nix/store/y4gg9czp09lrk6rvvpka1fq8ac9ryk1a-readline-7.0p5
  /nix/store/yihw9g7f4b1qcvblj3kr03jfy1nj3kq1-gawk-5.1.0
copying path '/nix/store/whb5hb6lb2c5fl911i4yb344xfc5b6dw-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/4w5l0b8x9vfy4zprh07dzx1c5hyp4dw7-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/hxv5xmxpsbv1xfl4f84d180xyyqp2f6i-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/5ymjz97754jc6alp50cq1i3iv0jbg8b2-bzip2-1.0.6.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/frf2p5qmgs88f3c77j3zs92rpylxh84w-diffutils-3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/wqgk4p3hch2mz8yl7giy4dm0yk3n89gf-bzip2-1.0.6.0.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ap2bmhm43v7bz9lbdj61hazh6f4wxx2y-ed-1.17' from 'https://cache.nixos.org'...
copying path '/nix/store/j1pkn9109012wwi992xnfj53razgbdvm-findutils-4.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yihw9g7f4b1qcvblj3kr03jfy1nj3kq1-gawk-5.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g2fna66r9m081w1h1zj857j06jigx6cq-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/s7crpcbda751bx87jyrf989ln8l6vbg3-gnused-4.8' from 'https://cache.nixos.org'...
copying path '/nix/store/rc34ffh62g42vavbsiw5aididd1dmwl4-gnutar-1.34' from 'https://cache.nixos.org'...
copying path '/nix/store/9hxb506q8285gckhdacr72qx3zlkxrl6-gzip-1.10' from 'https://cache.nixos.org'...
copying path '/nix/store/9m4hy7cy70w6v2rqjmhvd7ympqkj6yxk-ncurses-6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/rmhwi0jcya8f87gzk2jjdwv4hifmmbb4-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/8gglmz7sf4l587n38vh3z7y8h8lflaa3-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/nn70k5w99m6y59ldxlnb1x6j4q8bbjbq-patchelf-0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/y4gg9czp09lrk6rvvpka1fq8ac9ryk1a-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/rdslqn6gj1a27laa1xcn0hm147v5an7z-xz-5.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/fgbzvd4c6nly9m4dpczrxybdpkm8mnk3-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/4h03bnxv1c21yzl4vff0z8h2gh55k07y-xz-5.2.5-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4cbfz95883qj70siyfj0jnal71hdrpsy-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0-17-generic, Ubuntu, 21.04 (Hirsute Hippo)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(ngaertne): `"nixpkgs-21.11pre292293.84aa23742f6"`
 - nixpkgs: `/home/ngaertne/.nix-defexpr/channels/nixpkgs`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: gambit, gerbil
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124909
