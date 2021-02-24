From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.kubernetes does not allow other runtimes than docker
Date: Wed, 24 Feb 2021 15:09:03 +0000
Message-ID: <114247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114247
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**NOTE:** This is not strictly a bug, didn't know which issue template would be the most fitting.

**Describe the bug**
Kubernetes can use different container runtimes, one of them being docker [1]. The support for docker has been deprecated in kubernetes [2] so while it technically still can be used, it will be a common setup to use containerd instead. 
The `services.kubernetes` service has no option to set a runtime, but instead [sets up docker](https://github.com/NixOS/nixpkgs/blob/c7d0dbe094c988209edac801eb2a0cc21aa498d8/nixos/modules/services/cluster/kubernetes/default.nix#L225) when `kubelet.enable` is true.

This makes the service basically unusable if you want to use something other than docker. I would like to have support for containerd aswell. How much work would have to be done to support it? Is just adding an additional config option to select a backend enough? Are there other incompatibilities that have to be kept in mind?

I'm considering submitting a PR to add support for other runtimes, but I'm not sure how significant this change will have to be. If I can get some hints on the steps needed to add this to nixpkgs specifically, I'd be glad to help out (and scratch my own itch :wink: )


**To Reproduce**
Steps to reproduce the behavior:
1. services.kubernetes.enable = true
2. Try to use containerd instead of docker


**Expected behavior**
There should be an option to select the runtime that kubernetes will use to start containers

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**

[1] https://kubernetes.io/docs/setup/production-environment/container-runtimes/
[2] https://kubernetes.io/blog/2020/12/02/dont-panic-kubernetes-and-docker/
[3] https://github.com/NixOS/nixpkgs/blob/c7d0dbe094c988209edac801eb2a0cc21aa498d8/nixos/modules/services/cluster/kubernetes/default.nix#L225


**Notify maintainers**
@johanot  @saschagrunert @rnhmjoj @worldofpeace @Infinisil @offlinehacker 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 21.05.20210217.6b1057b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/srvplqq673sqd9vyfhyc5w1p88y1gfm4-source`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: services.kubernetes
# a list of nixos modules affected by the problem
module: kubernetes
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114247
