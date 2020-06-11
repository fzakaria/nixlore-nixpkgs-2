From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mruby fails tests on master
Date: Thu, 11 Jun 2020 04:04:29 +0000
Message-ID: <90121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90121
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`mruby` cannot be built from current master due to failing tests.

**To Reproduce**
1. `nix-build '<nixpkgs>' -A mruby`

**Additional context**
Relevant logs:
```
>>> Bintest test <<<
bintest - Command Binary Test

.......FFF......FF..........................
Fail: regression for #1564 (mrbgems: mruby-bin-mruby)
 - Assertion[1]
    Fail: assert_mruby (mrbgems: mruby-bin-mruby)
     - Assertion[1-2] standard error.
        Expected /\A-e:1:2: syntax error, .*\n\z/ to be === "-e:1:2: syntax error\n".
 - Assertion[2]
    Fail: assert_mruby (mrbgems: mruby-bin-mruby)
     - Assertion[2-2] standard error.
        Expected /\A-e:1:3: syntax error, .*\n\z/ to be === "-e:1:3: syntax error\n".
Fail: mruby -c option (mrbgems: mruby-bin-mruby)
 - Assertion[2]
    Fail: assert_mruby (mrbgems: mruby-bin-mruby)
     - Assertion[2-2] standard error.
        Expected /\A-e:1:7: syntax error, .*\n\z/ to be === "-e:1:7: syntax error\n".
  Total: 44
     OK: 39
     KO: 5
  Crash: 0
Warning: 0
   Skip: 0
   Time: 0.16 seconds
rake aborted!
Command Failed: [ruby test/bintest.rb /build/source/mrbgems/mruby-compiler /build/source/mrbgems/mruby-bin-mirb /build/source/mrbgems/mruby-bin-mruby /build/source/mrbgems/mruby-bin-strip]

make: *** [Makefile:12: test] Error 1
```
**Notify maintainers**
@nicknovitski

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.118, NixOS, 20.09.git.452fe6ac8e8M (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre218613.ae6bdcc5358"`
 - channels(noneucat): `""`
 - nixpkgs: `/home/noneucat/Documents/NixPkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mruby
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90121
