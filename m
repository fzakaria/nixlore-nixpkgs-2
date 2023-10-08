From: "felixsanz" <felixsanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualisation.oci-containers and running podman as user (rootless)
Date: Sun, 08 Oct 2023 13:59:26 +0000
Message-ID: <259770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259770
X-GitHub-Login: felixsanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Podman is more or less intended to be run as user, not root (rootless containers).

[oci-containers](https://raw.githubusercontent.com/NixOS/nixpkgs/release-23.05/nixos/modules/virtualisation/oci-containers.nix) is a simple wrapper that generates a few systemd services and runs them as root.

Currently this can be bypassed by changing the systemd's service user/group as follows:
```nix
systemd.services.<name>.serviceConfig = { User = "xxx"; Group = "xxx"; };
```
The problem is that the `cidfile` ([example](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/virtualisation/oci-containers.nix#270)) is hardcoded using this path: `--cidfile=/run/podman-${escapedName}.ctr-id"`.

So even if you change the user/pass, the user will not have permissions to write the cidfile.

I understand that this behaviour is intended because `oci-containers` wants to support both backends (docker and podman), but can we have an option like `virtualisation.oci-containers.containers.<name>.podmanOwnership = "1000:100";` ?

With this option podman should execute as that user. The number of required changes in the nix file seems to be small:

1. Add `User="xxx"; Group="xxx";` to `serviceConfig` -> [Line 314](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/virtualisation/oci-containers.nix#L314)
2. Where cidfile appears, add an if condition like `if (cfg.podmanOwnership) then /run/user/$user/... else /run/...` -> [Line 258](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/virtualisation/oci-containers.nix#258), [Line 270](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/virtualisation/oci-containers.nix#270), [Line 287](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/virtualisation/oci-containers.nix#287), [Line 290](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/virtualisation/oci-containers.nix#290)
3. I already done this and tested it. Doesn't seem to work because systemd doesn't recognize that the container is running and keeps restarting it over and over again. Fix this issue somehow (this is what prevents me from making a PR, sorry)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure oci-containers.
4. Use `systemd.services."xxx".serviceConfig = { User = "xxx"; Group = "xxx"; };` to change a service.
5. Container can't run

### Expected behavior

Be able to run podman rootless containers.

### Screenshots

### Additional context

### Notify maintainers

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5-zen1, NixOS, 23.11 (Tapir), 23.11.20231001.fdd898f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259770
