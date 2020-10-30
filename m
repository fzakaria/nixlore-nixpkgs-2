From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchzip: remove write permissions for unpacked files
Date: Fri, 30 Oct 2020 00:01:18 +0000
Message-ID: <102114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102114
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes https://github.com/NixOS/nixpkgs/issues/38649

Some zip files contain [4.4.15 external file attributes](https://pkware.cachefly.net/webdocs/casestudies/APPNOTE.TXT) that may set the write bit of unpacked files. This change ensures that all files fetched & unpacked with `fetchzip` will have their write bits cleared as final step. This change should not affect the hash of any outputs built with `fetchzip`.

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  I manually rebuilt all projects that used `extraPostFetch` as a workaround, and they all still resolve to the their original hashes. However, ipmicfg isn't exposed through an attribute, and when I tried to build it, it failed with:
  ```
  End-of-central-directory signature not found
  ```
  Should it just be removed?
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102114
base-commit: ea84f9d409d0a2216b592591a14608d2148067dc
