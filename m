From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docs/go: Document respected attributes better
Date: Sat, 12 Sep 2020 18:53:04 +0000
Message-ID: <97856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97856
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~~Often, both for `shadowfox` and for `pistol` as well (see [this](https://github.com/NixOS/nixpkgs/pull/85452#pullrequestreview-395915896)), I experience issues setting `-ldflags` for go builds. I debugged this a bit, and for shadowfox, the package in test, `go install` _was_ called with my `-ldflags` (set from `buildFlagsArray`), but something unclear was wrong with the quoting, and either `go install` failed or `link` (Go's internal linker seen called if you use `NIX_DEBUG = 3`) didn't use it from some reason.~~

~~I had easy success with this new option for `gotify-cli` and `shadowfox-updater` - no double or mixed quotes usage.~~

It's hard to get `ldflags` / `buildFlagsArray` right, this PR improves the docs on the matter.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97856
base-commit: f569e1f399633976dbb3142966aaed68dd0d6e5e
