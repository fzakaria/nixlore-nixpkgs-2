From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_tor-browser-bundle-bin:_10.0.5_=E2=86=92_10.0.7?=
Date: Wed, 23 Dec 2020 02:00:04 +0000
Message-ID: <107437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107437
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
tor-browser-bundle-bin doesn't build because the 10.0.5 sources have been taken down.  Also, security fixes:
  CVE-2020-16042: Operations on a BigInt could have caused uninitialized
  CVE-2020-26971: Heap buffer overflow in WebGL
  CVE-2020-26973: CSS Sanitizer performed incorrect sanitization
  CVE-2020-26974: Incorrect cast of StyleGenericFlexBasis resulted in a
  CVE-2020-26978: Internal network hosts could have been probed by a
  CVE-2020-35111: The proxy.onRequest API did not catch view-source URLs
  CVE-2020-35112: Opening an extension-less download may have
  CVE-2020-35113: Memory safety bugs fixed in Firefox 84 and Firefox ESR

Release notes: https://blog.torproject.org/new-release-tor-browser-1007

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
    885,439,768 → 885,417,456
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107437
base-commit: a1fb1e9ef855a84c89a5ef419dde18300dcbb336
