From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Mon, 02 Nov 2020 17:29:00 +0000
Message-ID: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Initial implementation of reMarkable 1 cross-compile. Doesn't rely on the company-provided toolchain, so if the user wants to run Nix-build binaries on the device they have two options:

- compile to static binaries
- install Nix on the device and use `nix-copy-closure`

Try out a build with
```bash
$ nix-build --argstr system 'x86_64-linux' -A pkgs.pkgsCross.remarkable1.hello
$ sha256sum ./result/bin/hello 
ab10b198df6f61efaa98ef1ced6ec94c651489871c556b365138b5a42891820d  ./result/bin/hello
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Pinging some people who I've talked to on IRC/seen add infra in the commits. @cleverca22 @matthewbauer . Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102503
base-commit: 79086e5d55e037b994c839c2894a3667ae72547b
