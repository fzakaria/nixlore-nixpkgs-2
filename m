From: "kuwii" <kuwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build spice-gtk package: Python module pyparsing not found
Date: Mon, 14 Feb 2022 05:15:07 +0000
Message-ID: <159940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159940
X-GitHub-Login: kuwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When `spice-gtk` is in `environment.systemPackages`, `nixos-rebuild` will fail at building the package.

Related logs:

```
spice-common| Program python3 found: YES (/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/bin/python3.9)
spice-common| Message: Checking for python module six
spice-common| Message: Checking for python module pyparsing

subprojects/spice-common/meson.build:140:6: ERROR: Problem encountered: Python module pyparsing not found

A full log can be found at /build/spice-gtk-0.37/build/meson-logs/meson-log.txt
error: builder for '/nix/store/mgs5j3b4baqjw322k7gfhx8if3wgssq3-spice-gtk-0.37.drv' failed with exit code 1
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `spice-gtk` to `environment.systemPackages` of configurations.
2. Update channel by `sudo nix-channel --update`.
3. Rebuild system by `sudo nixos-rebuild boot`.
4. The error occurs.

### Expected behavior

The rebuild process should success without error.

### Screenshots

![Screenshot_20220214_130543](https://user-images.githubusercontent.com/10705175/153803810-bdaac02b-3fab-4c57-8d14-ef2ad8b26a07.png)

### Notify maintainers

@xeji

### Metadata

Output of `nix-shell -p nix-info --run "nix-info -m"`:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159940
