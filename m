From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rubyMinimal: don't reference stdenv.cc
Date: Sun, 07 Jun 2020 07:42:37 +0000
Message-ID: <89726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89726
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I noticed ruby's builder was already supporting removing stdenv.cc references but this was not complete.

- Fix https://github.com/NixOS/nixpkgs/issues/89445 .
- Make the build flag `removeReferenceToCC` remove all references, not only in `$out/lib/libruby`.

###### Things done

- [x] Added flag to disable JIT support in Ruby,
- [x] Made `removeReferenceToCC` remove also refs in `rbconfig.rb`.
- [x] Disabled JIT and enabled `removeReferenceToCC` in the build of `rubyMinimal`.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Maintainers

cc @vrthra & @manveru

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89726
base-commit: 1c3e3e081c22ba4dbf8f1b8cb31a55830596b838
