From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mkvtoolnix: 53.0.0 -> 55.0.0
Date: Sun, 14 Mar 2021 09:55:15 +0000
Message-ID: <116296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116296
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update `mkvtoolnix` to the latest version. This may lead to a possible merge conflict with the automatic pull request https://github.com/NixOS/nixpkgs/pull/114742

###### Change details

- The new `-lc++fs` is needed for `clang7` because `mkvtoolnix` now uses the `c++17 std::filesystem` instead of the `boost/filesystem`.
- The `"-DCMAKE_INSTALL_PREFIX="` cmake flag removes the prefix to fix the
```bash
ld: warning: directory not found for option
'-L/nix/store/3wzvdvkj8aajgnn6l240vq5fbgvjw91w-libmatroska-1.6.2//nix/store/3wzvdvkj8aajgnn6l240vq5fbgvjw91w-libmatroska-1.6.2/lib'
```
(See the [latest hydra logs](https://hydra.nixos.org/build/138004974/nixlog/1))

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116296
base-commit: 667d42647ef39c0a3c8022ff5f368b55ef1940ee
