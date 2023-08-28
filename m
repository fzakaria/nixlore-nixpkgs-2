From: "lugeha" <lugeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: grapejuice
Date: Mon, 28 Aug 2023 23:12:28 +0000
Message-ID: <252052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252052
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build package 'grapejuice'

### Build log

https://gist.github.com/lugeha/fdc5dfaa0296aa98c8ff6b49474baea0

`/nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/bin/python3: No module named pip`

### Additional context

Fixed by adding python3Packages.pip to propagatedBuildInputs

```nix
overlay = final: prev: {
    grapejuice = prev.grapejuice.overrideAttrs (old: {
        propagatedBuildInputs = old.propagatedBuildInputs ++ [
            prev.python3Packages.pip
         ];
    });
};
```
### Notify maintainers

@artturin @helium

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7-zen1, NixOS, 23.11 (Tapir), 23.11.20230814.b91a4d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252052
