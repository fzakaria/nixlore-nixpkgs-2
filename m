From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: enable brotli by default
Date: Fri, 12 Feb 2021 23:09:09 +0000
Message-ID: <112947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Confusion in IRC that brotli is not working with curl.
```
$ nix path-info -Shf . curl
/nix/store/sw3vfzfa9gbk9h0czxs1wyz3y7ly59ja-curl-7.74.0-bin       40.4M
$ nix path-info -Shf . curl
/nix/store/k2lvv1vr0s02ibdjiilg4f1hw50k3i7i-curl-7.74.0-bin       42.1M
$ nix path-info -Shf . curlFull
/nix/store/x61awwd2nxy841dx0bfmhwjx4rv70qgn-curl-7.74.0-bin       56.6M
 ```
ldapSupport could be enabled by default for curl and curlFull could be removed entirely but it increase the full closure size by a bit.

Alternative to that would be to remove curlFull and do not enable ldap support in any curl package by default.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112947
base-commit: 0667f269fc138184d930d606b2a1dc4e9e6187f7
