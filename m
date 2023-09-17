From: "KyleSanderson" <KyleSanderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: containerd is perpetually started every `nixos-rebuild switch`
Date: Sun, 17 Sep 2023 22:32:20 +0000
Message-ID: <255768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255768
X-GitHub-Login: KyleSanderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
containerd seems to get restarted every single time a rebuild occurs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nixos-rebuild switch
2. ps aux | grep k3s

### Expected behavior
Single containerd.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```
  services.k3s.extraFlags = toString [
        "--service-node-port-range=1-65535"
        "--disable=metrics-server"
        "--disable=traefik"
        "--write-kubeconfig-mode=0644"
  ];
```

### Notify maintainers
cc @euank @Mic92 @yajo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.05 (Stoat), 23.05.3427.e5f018cf150e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255768
