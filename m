From: "michaeljmcd" <michaeljmcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error installing SWI Prolog 8.3.9 from nixpkgs unstable
Date: Tue, 04 May 2021 19:39:57 +0000
Message-ID: <121730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121730
X-GitHub-Login: michaeljmcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
An error (below) is thrown when attempting to install swi-prolog on macOS Big Sur.

     /nix/store/59hdixd6qf2jq5mj0bqiwrhy7621wa7j-stdenv-darwin/setup: line 88: /build/source/boot/init.pl: No such file or directory

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-env -iA nixpkgs.swiProlog`

**Expected behavior**
SWI Prolog installation to succeed.

**Screenshots**
Here is the result I get:

```
$ nix-env -iA nixpkgs.swiProlog                                                                                                                                                                    
installing 'swi-prolog-8.3.9'
these derivations will be built:
  /nix/store/kccq7m0zmjkzny847ynmffvpc6vmyfsa-swi-prolog-8.3.9.drv
building '/nix/store/kccq7m0zmjkzny847ynmffvpc6vmyfsa-swi-prolog-8.3.9.drv'...
unpacking sources
unpacking source archive /nix/store/6mzhca45wskaf821ihvp9spcbqm01l64-source
source root is source
patching sources
/nix/store/59hdixd6qf2jq5mj0bqiwrhy7621wa7j-stdenv-darwin/setup: line 88: /build/source/boot/init.pl: No such file or directory
builder for '/nix/store/kccq7m0zmjkzny847ynmffvpc6vmyfsa-swi-prolog-8.3.9.drv' failed with exit code 1
error: build of '/nix/store/kccq7m0zmjkzny847ynmffvpc6vmyfsa-swi-prolog-8.3.9.drv' failed
```

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
> $ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                        
these paths will be fetched (1.46 MiB download, 7.88 MiB unpacked):
  /nix/store/3kz8p0rh7h260ky00ysjsg7q07jn41i2-bash-interactive-4.4-p23-dev
  /nix/store/6v47rygwaahny2wsmn9avnczf0sd2dn3-DarwinTools-1
  /nix/store/8c94id8pana0v7wq5ipvam6sfjwg8w1w-bash-interactive-4.4-p23-doc
  /nix/store/ff1d4zkny91w0cg8jdzfm6rlvcmpldwf-bash-interactive-4.4-p23-info
  /nix/store/gqvdmb1q5llvhccqm8ap7fxidhxfh67b-bash-interactive-4.4-p23-man
  /nix/store/i8dxjfdkf4ipnbnqr7ws4q4hjqxmiszq-bash-interactive-4.4-p23
  /nix/store/mcj5lk0cqds210nnspppynfwxnqf9ilw-readline-7.0p5
  /nix/store/sbazpkxvzplf2yfxcvq7q0f1v6qmfiva-nix-info
copying path '/nix/store/8c94id8pana0v7wq5ipvam6sfjwg8w1w-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/6v47rygwaahny2wsmn9avnczf0sd2dn3-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/ff1d4zkny91w0cg8jdzfm6rlvcmpldwf-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/gqvdmb1q5llvhccqm8ap7fxidhxfh67b-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/sbazpkxvzplf2yfxcvq7q0f1v6qmfiva-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/mcj5lk0cqds210nnspppynfwxnqf9ilw-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/i8dxjfdkf4ipnbnqr7ws4q4hjqxmiszq-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/3kz8p0rh7h260ky00ysjsg7q07jn41i2-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(jisamm9): `"nixpkgs-21.05pre286634.9775b39fd45"`
 - nixpkgs: `/Users/myuser/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121730
