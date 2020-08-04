From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_jruby:_9.2.12.0_=E2=86=92_9.2.13.0?=
Date: Tue, 04 Aug 2020 18:38:38 +0000
Message-ID: <94672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94672
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bump JRuby to latest release
https://www.jruby.org/2020/08/03/jruby-9-2-13-0

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I built the latest JRuby package and ran the following
```bash
> nix-build -E 'with import <nixpkgs> {}; callPackage ./pkgs/development/interpreters/jruby {}' --pure
> cd ./result/bin

> PATH=$(pwd):$PATH ruby -e 'puts RUBY_VERSION'
2.5.7

> PATH=$(pwd):$PATH gem env
RubyGems Environment:
  - RUBYGEMS VERSION: 3.0.6
  - RUBY VERSION: 2.5.7 (2020-08-03 patchlevel 0) [java]
  - INSTALLATION DIRECTORY: /nix/store/g4pfrjl276hc1rxccdxccrpk2nw1qk8j-jruby-9.2.13.0/lib/ruby/gems/shared
  - USER INSTALLATION DIRECTORY: /home/fmzakari/.gem/jruby/2.5.0
  - RUBY EXECUTABLE: /nix/store/g4pfrjl276hc1rxccdxccrpk2nw1qk8j-jruby-9.2.13.0/bin/jruby
  - GIT EXECUTABLE: /home/fmzakari/.nix-profile/bin/git
  - EXECUTABLE DIRECTORY: /nix/store/g4pfrjl276hc1rxccdxccrpk2nw1qk8j-jruby-9.2.13.0/bin
  - SPEC CACHE DIRECTORY: /home/fmzakari/.gem/specs
  - SYSTEM CONFIGURATION DIRECTORY: /nix/store/g4pfrjl276hc1rxccdxccrpk2nw1qk8j-jruby-9.2.13.0/etc
  - RUBYGEMS PLATFORMS:
    - ruby
    - universal-java-1.8
  - GEM PATHS:
     - /nix/store/g4pfrjl276hc1rxccdxccrpk2nw1qk8j-jruby-9.2.13.0/lib/ruby/gems/shared
     - /home/fmzakari/.gem/jruby/2.5.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94672
base-commit: 6ed882d7e831c191cd729ccd3d2662a612ffd7fb
