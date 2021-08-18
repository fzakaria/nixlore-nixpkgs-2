From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpgme: move flaky patch URLs to local files.
Date: Wed, 18 Aug 2021 21:10:50 +0000
Message-ID: <134714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134714
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There was an attempt to fix a build failure in https://github.com/NixOS/nixpkgs/pull/134354 , but the URL in that PR seems to error out and produce a 404, that it's probably best to just use local patches to unbreak builds for now:
```
 % curl -XGET -I https://files.gnupg.net/file/data/2ufcg7ny5jdnv7hmewb4/PHID-FILE-7iwvryn2btti6txr3bsz/file
HTTP/2 404 
date: Wed, 18 Aug 2021 21:30:24 GMT
server: Apache/2.4.46 (Debian)
x-frame-options: Deny
strict-transport-security: max-age=31536000
content-security-policy: default-src https://files.gnupg.net; img-src https://files.gnupg.net data:; style-src https://files.gnupg.net 'unsafe-inline'; script-src https://files.gnupg.net; connect-src 'self'; frame-src 'self'; frame-ancestors 'none'; object-src 'none'; form-action 'self'; base-uri 'none'
referrer-policy: no-referrer
cache-control: no-store
expires: Sat, 01 Jan 2000 00:00:00 GMT
x-content-type-options: nosniff
content-length: 7990
content-type: text/html; charset=UTF-8

```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134714
base-commit: 17070fb8a8c17143211213dbb05c0cb704c9b377
