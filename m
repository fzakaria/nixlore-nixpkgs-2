From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kubernetes: misc fixes
Date: Tue, 01 Dec 2020 21:30:34 +0000
Message-ID: <105619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105619
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- don't install unnecessary binaries

~1100MB -> ~700MB

- ~~conversion-gen~~
- ~~deepcopy-gen~~
- ~~defaulter-gen~~
- e2e.test
- ~~gendocs~~
- ~~genkubedocs~~
- ~~genman~~
- ~~genyaml~~
- ~~go-bindata~~
- ~~go2make~~
- kube-addons
- kube-apiserver
- kube-controller-manager
- kube-proxy
- kube-scheduler
- kubeadm
- kubectl
- kubelet
- mk-docker-opts.sh
- ~~openapi-gen~~
- ~~prerelease-lifecycle-gen~~

Also:

- remove go-bindata, already vendored by upstream
- use installShellFiles, add kubeadm completion
- require kubeadm/kubectl so installPhase can't be broken

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105619
base-commit: c06318e69f353a38cc24f09d82c939fde2c01ae6
