From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Add_=E2=80=9Cjson2yaml=E2=80=9D_to_top-level?=
Date: Thu, 27 May 2021 22:27:21 +0000
Message-ID: <124706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124706
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There is already `yaml2json` at top-level, it would be more convenient to also symmetrically have `json2yaml` at top-level. So instead of this:
``` sh
echo 'foo: 123' | nix run nixpkgs.yaml2json -c yaml2json | nix run nixpkgs.haskellPackages.json2yaml -c json2yaml
```
One would just write:
``` sh
echo 'foo: 123' | nix run nixpkgs.yaml2json -c yaml2json | nix run nixpkgs.json2yaml -c json2yaml
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124706
base-commit: 8917ffe7232e1e9db23ec9405248fd1944d0b36f
