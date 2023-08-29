From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubelet assumes containerd
Date: Tue, 29 Aug 2023 23:11:53 +0000
Message-ID: <252232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252232
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable the kubelet (`services.kubernetes.kubelet.enable = true;`
2. disable containerd (`virtualisation.containerd.enable = lib.mkForce false;`)
3. `systemctl start kubelet`

### Expected behavior
The kubelet should not and doesn't have to depend on systemd

This [prestart](https://github.com/NixOS/nixpkgs/blob/c540061ac8d72d6e6d99345bd2d590c82b2f58c1/nixos/modules/services/cluster/kubernetes/kubelet.nix#L274) makes calls to containerd causing the unit to fail. You do not need containerd to run the kubelet in fact today we offer the ability to change it with https://search.nixos.org/options?channel=23.05&show=services.kubernetes.kubelet.containerRuntimeEndpoint&from=0&size=50&sort=relevance&type=packages&query=containerrun

### Additional context
Fixes this would require taking into account of logic for a bunch of CRIs it should be optional

### Notify maintainers

@fpletz

I think this should be removed as a whole.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/gd9mmij8iifhldkhjsgbr08i55nm4lsg-nix-info
copying path '/nix/store/gd9mmij8iifhldkhjsgbr08i55nm4lsg-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.05 (Stoat), 23.05.20230825.74e5bdc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252232
