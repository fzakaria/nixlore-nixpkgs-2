From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git: add osxkeychainSupport option
Date: Tue, 09 Feb 2021 11:04:38 +0000
Message-ID: <112503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112503
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

add a new `osxkeychainSupport` option to `git` package in order to be able to disable osxkeychain credential helper if no
wanted / necessary. Keep it `true` by default such that current logic is not affected.

I personally prefer [`git-pass-helper`](https://github.com/languitar/pass-git-helper) to manage my secrets because it is platform independent.


##### Workaround

Set environment variable `GIT_CONFIG_NOSYSTEM=1` which ignores all config from `/etc/gitconfig`.


##### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`) (-> on macOS)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date (-> however not sure if I overlooked some documentation)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).


##### Disclaimer

* I am quite new to `nix` ecosystem and the first system I ported was a new MacBook and therefore MacOS. All other systems do not run nix yet but I am working on it.
* I didn't manage to test it using new `osxkeychainSupport` as it seems that my `--arg osxkeychainSupport false` is ignored while building `git` with `nix-build --argstr osxkeychainSupport false -A git -I $(pwd)` :-( (the resulting `git` works however but still has `/etc/gitconfig` with credential helper)
* However using `nix-build --argstr system "i686-linux" -A git -I $(pwd)` works and tries to generate new derivations...

Any help is appreciated :-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112503
base-commit: b14d8bae274a876f1ce1fc4ce47644c936622031
