From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ngircd: 25 -> 26
Date: Fri, 10 Jul 2020 10:19:14 +0000
Message-ID: <92843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92843
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes: https://nvd.nist.gov/vuln/detail/CVE-2020-14148
New version: https://github.com/ngircd/ngircd/blob/rel-26/ChangeLog

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

nixpkgs-update fails with a funny error:
```
2020-07-05T17:52:23 ngircd 25 -> 26 https://repology.org/metapackage/ngircd/versions
2020-07-05T17:52:36 [version] 
2020-07-05T17:52:37 FAIL stderr did not split as expected full stderr was: 
error: anonymous function at /var/cache/nixpkgs-update/nixpkgs/pkgs/build-support/fetchurl/default.nix:38:1 called with unexpected argument 'sha266', at /var/cache/nixpkgs-update/nixpkgs/pkgs/servers/irc/ngircd/default.nix:6:9
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92843
base-commit: cf47c64ee716a897d64e0667e6241e543c6ad8cc
