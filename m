From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.bootstrapped-pip
Date: Tue, 03 Oct 2023 12:41:28 +0000
Message-ID: <258789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258789
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python3Packages.bootstrapped-pip`

### Build log

```
Sourcing pip-install-hook
Sourcing setuptools-build-hook
Using setuptoolsShellHook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/3npd05871gb7x3pwnc8knxzym85lk83i-source
unpacking source archive /nix/store/i93kp0l5ziy1f6805j61770msyya9dcx-source
Cannot copy /nix/store/i93kp0l5ziy1f6805j61770msyya9dcx-source to source: destination already exists!
Did you specify two "srcs" with the same "name"?
do not know how to unpack source archive /nix/store/i93kp0l5ziy1f6805j61770msyya9dcx-source
```

### Additional context

The cause of the build failure is that the sources of `bootstrapped-pip`, i.e. `wheel.src pip.src setuptools.src`, shared the same `name` attribute. These srcs used to be named with `"${pname}-${version}-source"`, hence not conflicting with each other. But they were changed to `source` respectively in the following commits:

- `setuptools.src`: https://github.com/NixOS/nixpkgs/commit/5a9dda28aa00dd88de3329c29bcdae40591d4634
- `pip.src`: https://github.com/NixOS/nixpkgs/commit/ab5543735a9386e249c54e29789b167dc2515172
- `wheel.src`: https://github.com/NixOS/nixpkgs/commit/3cd71e0ae67cc48f1135e55bf78cb0d67b53ff86

Now that `bootstrapped-pip` is not needed to bootstrap anything, maybe it is time to remove it from nixpkgs.

### Notify maintainers

@FRidh @mweinelt @jonringer @tjni

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.54, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.14.1`
 - channels(root): `""`
 - channels(sharzy): `""`
 - nixpkgs: `/nix/store/plpchaphxpss1kpj11bv5bbkcww0y6rh-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258789
