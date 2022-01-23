From: "kciredor" <kciredor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Not all python modules appear in `pip freeze` (example: ropper)
Date: Sun, 23 Jan 2022 08:27:02 +0000
Message-ID: <156276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156276
X-GitHub-Login: kciredor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing multiple python packages they all appear in the listing of `pip freeze`, except for instance [ropper](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/python-modules/ropper/default.nix). Furthermore the ropper binary does not end up in PATH.

### Steps To Reproduce
Steps to reproduce the behavior:
Partial of my configuration.nix:
```
environment.systemPackages = with pkgs; [
  (python39.withPackages(ps: with ps; [
    pip

    capstone
    keystone-engine
    unicorn

    ropper
  ]))
];
```

Adding python39Packages.ropper directly results in more strange behaviour: ropper still does not show up in `pip freeze`, but it does add the binary to my PATH.

### Expected behavior
Like other python packages, the ropper package should also end up as installed in `pip freeze` and the binary should end up in my PATH.

### Notify maintainers
@bennofs
@FRidh

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.0, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.335391.77aa71f66fd, nixos-hardware, nixos-unstable-22.05pre347261.6d8215281b2, nur"`
 - channels(kciredor): `"home-manager-21.11, nixos-hardware, nixos-unstable-22.05pre343944.ff377a78794, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156276
