From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/nginx: disable MemoryDenyWriteExecute for pkgs.openresty
Date: Tue, 12 Oct 2021 20:33:37 +0000
Message-ID: <141408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141408
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

see #140655

###### Things done

All the NGINX tests seem to be passing.
```
❯ nix-build nginx*.nix
/nix/store/dwz5jczgrsamaxvfk6rv4zxw6pz6j6pp-vm-test-run-nginx-auth
/nix/store/sh6s1gc97s3426aa1q7408y5wh0kr33s-vm-test-run-nginx-etag
/nix/store/9196zqwvgmj7pssa6r839hrqqi61gn7y-vm-test-run-nginx
/nix/store/c9p2hp2h3z91mdp7r2kqjmqv5mdf9pc4-vm-test-run-nginx-pubhtml
/nix/store/s6ndxbii45rpj5nmw5nhnkwja09i8f0d-vm-test-run-nginx-sandbox
/nix/store/fvmpxx5j981mw1bbcipw84305196z867-vm-test-run-nginx-sso
/nix/store/qhdxvxxkank0v9zxfjkkymcz90x2n2y6-vm-test-run-nginx-variant-nginxMainline
/nix/store/vx9g43j4szf4nmlwcpg5k52q5d3wqzcj-vm-test-run-nginx-variant-nginxQuic
/nix/store/7xmgwb6qpp5bddlgkczw75bzpfnarry1-vm-test-run-nginx-variant-nginxShibboleth
/nix/store/l0hg26j19lzprp9fgxqxbhynd6vvp3qj-vm-test-run-nginx-variant-nginxStable
/nix/store/xcb880bjljkxl02v42n1x3rzfkn19x8v-vm-test-run-nginx-variant-openresty
/nix/store/zd18wb10k1h844xlh7ihh7ycgygrfysq-vm-test-run-nginx-variant-tengine
```
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141408
base-commit: ea4c59521093c8b4c31c54eabd8f16cd1f7dda9a
