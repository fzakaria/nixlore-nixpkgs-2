From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: package all supported versions
Date: Wed, 01 Feb 2023 09:32:48 +0000
Message-ID: <213943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213943
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
K3s, just like with normal k8s, has a very specific [version skew policy](https://kubernetes.io/releases/version-skew-policy/#supported-component-upgrade-order).

Summarizing, to have a successful HA cluster upgrade, you need to:

1. Upgrade your server nodes to the latest *patch* version available. One node at a time.
2. Do the same operation with worker nodes, in no particular order.
3. Repeat steps 1-2, but this time upgrading to the latest patch version in the *next minor* version.
4. Repeat step 3 until reached the *desired minor* version.

Latest k3s in NixOS 22.05: https://github.com/NixOS/nixpkgs/blob/0874168639713f547c05947c76124f78441ea46c/pkgs/applications/networking/cluster/k3s/default.nix#L49

And in Nixos 22.11: https://github.com/NixOS/nixpkgs/blob/0218941ea68b4c625533bead7bbb94ccce52dceb/pkgs/applications/networking/cluster/k3s/default.nix#L50

**There's no 1.24.x version available** AFAICS.

This problem unnecessarily complicates the upgrade from NixOS 22.05 to 21.11.

### Expected behavior
A similar problem happens with python, and nixpkgs has `python38`, `python39`, `python310` and `python311` packages. Of course, there's a default rolling `python3` one too.

I would expect to be able to have the same structure for k3s. There should be `k3s123`, `k3s124`, `k3s125`, `k3s126`... and a `k3s` one which points to the latest release always.

That would allow decoupling k3s from NixOS upgrades. It would also let us keep on getting patch updates for older k3s versions in newer NixOS systems (which BTW is a requirement for a safe upgrade, as indicated above).

Given k8s clusters leverage critical production deployments usually, and upgrades involve drain of nodes and a lot of specific processes, I think this enhancement is very important and would make NixOS an even better candidate for a base system for these kind of workloads.

### Additional context
See [this related forum question](https://discourse.nixos.org/t/recommended-way-to-upgrade-k3s/24103).

In [this announcement](https://kubernetes.io/blog/2021/07/20/new-kubernetes-release-cadence/) and [this page](https://endoflife.date/kubernetes) you can read that the release cadence of kubernetes is about 3 minor versions per year. NixOS' has 2 stable versions per year. This means that, even if the k3s package is up to date all the time, **the same problem will happen in every stable NixOS release**.

### Notify maintainers

@euank @mic92 @superherointj

@moduon MT-1718

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213943
