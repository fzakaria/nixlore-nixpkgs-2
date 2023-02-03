From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kind.sigs.k8s.io do not work properly with rootless containers
Date: Fri, 03 Feb 2023 10:08:19 +0000
Message-ID: <214343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214343
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Kind (Kubernetes In Docker) do not work with Podman.

### Steps To Reproduce
```
{
  environment.systemPackages = with pkgs; [
    kind
  ];

  virtualisation = {
    podman = {
      enable = true;
      dockerCompat = true;
    };
  };
  systemd.enableUnifiedCgroupHierarchy = true;
}
```
```
❯ sudo systemctl show user@service.conf | grep Delegate
Delegate=yes
DelegateControllers=memory pids
❯ kind create cluster
enabling experimental podman provider
ERROR: failed to create cluster: running kind with rootless provider requires setting systemd property "Delegate=yes", see https://kind.sigs.k8s.io/docs/user/rootless/
❯
```
### Expected behavior

I'm able to use kind with podman.

### Notify maintainers

@offlinehacker
@rawkode

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8, NixOS, 22.11 (Raccoon), 22.11.2179.0218941ea68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - channels(alex): `"nixuns"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214343
