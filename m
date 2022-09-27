From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubernetes/kubeadm: setting a domain break the node and spam the logs
Date: Tue, 27 Sep 2022 23:55:02 +0000
Message-ID: <193256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193256
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
- I have a Kubernetes cluster and just set up `networking.domain` to use in other module.
- kubelet starts spamming `set 27 20:42:37 whiterun kubelet[8577]: E0927 20:42:37.127841    8577 kubelet.go:2422] "Error getting node" err="node \"whiterun.lucao.net\" not found"`
- Setting `services.kubernetes.kubelet.hostname` to `config.networking.hostName` mitigates the problem
### Steps To Reproduce
Steps to reproduce the behavior:
1. Write a basic kubernetes cluster with kubelet
2. Set a domain
3. `kubectl get nodes` will show your node as NotReady and `journalctl -f -u kubelet` will start spamming that line above over and over again

### Expected behavior
No breakage

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
https://github.com/NixOS/nixpkgs/blame/6b13dd0e9e7e0097bf796394386f0e88c33b172e/nixos/modules/services/cluster/kubernetes/kubelet.nix#L361

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
lucasew@whiterun ~ 0$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.64, NixOS, 22.05 (Quokka), 22.05.20220902.67e4507`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/etc/flake/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193256
