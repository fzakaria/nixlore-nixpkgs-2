From: "snoord" <snoord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stern: 1.14.0 -> 1.19.0
Date: Wed, 30 Jun 2021 04:47:42 +0000
Message-ID: <128726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128726
X-GitHub-Login: snoord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* Update to the latest release

Note that I had to add `subPackages = [ "." ];` to the derivation to avoid encountering this build error:
```sh
error: builder for '/nix/store/h536lmc9sj2zfk2h004waxfzjadrkic1-stern-1.19.0.drv' failed with exit code 1;
       last 10 log lines:
       > github.com/google/btree
       > github.com/peterbourgon/diskv
       > github.com/gregjones/httpcache/diskcache
       > k8s.io/client-go/discovery/cached/disk
       > k8s.io/cli-runtime/pkg/genericclioptions
       > github.com/stern/stern/cmd
       > github.com/stern/stern
       > Building subPackage ./cmd
       > Building subPackage ./hack/tools
       > main module (github.com/stern/stern) does not contain package github.com/stern/stern/hack/tools
       For full logs, run 'nix log /nix/store/h536lmc9sj2zfk2h004waxfzjadrkic1-stern-1.19.0.drv'.
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128726
base-commit: 44b9dc75591cce0105d2621a38ffdf130e213c2f
