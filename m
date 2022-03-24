From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pluto: init at 5.6.0
Date: Thu, 24 Mar 2022 08:55:45 +0000
Message-ID: <165582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165582
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Find deprecated Kubernetes apiVersions

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

tested with:
```
[nix][k8s-context]⋊> ~/r/p/nixpkgs on peter-pluto  nix-shell -I nixpkgs=https://github.com/peterromfeldhk/nixpkgs/archive/(git rev-parse HEAD).tar.gz -p pluto kubectl --run 'pluto detect-helm'                                    10:54:45
unpacking 'https://github.com/peterromfeldhk/nixpkgs/archive/817bf77574c47ceb731e96d8eae05a7fe17d3096.tar.gz'...
NAME                                                               KIND                VERSION          REPLACEMENT   REMOVED   DEPRECATED  
prometheus-operator/prometheus-operator-kube-state-metrics         PodSecurityPolicy   policy/v1beta1                 false     true        
prometheus-operator/prometheus-operator-prometheus-node-exporter   PodSecurityPolicy   policy/v1beta1                 false     true        
prometheus-operator/prometheus-operator-alertmanager               PodSecurityPolicy   policy/v1beta1                 false     true        
prometheus-operator/prometheus-operator-operator                   PodSecurityPolicy   policy/v1beta1                 false     true        
prometheus-operator/prometheus-operator-prometheus                 PodSecurityPolicy   policy/v1beta1                 false     true
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165582
base-commit: 5ff499b854c9a574dbd7c3a2d4c27778d1d05a35
