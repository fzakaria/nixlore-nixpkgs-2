From: "hackeryarn" <hackeryarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sassc lost version numbers
Date: Mon, 13 Dec 2021 23:23:43 +0000
Message-ID: <150611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150611
X-GitHub-Login: hackeryarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With the update to `3.6.2`, `sassc -v` no longer shows version numbers for `sassc` nor `libsass`.

Current output:

```
sassc: na
libsass: na
sass2scss: 1.1.1
sass: 3.5
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `sassc`
2. Try running `sassc -v`

### Expected behavior
Both the version for `sassc` and `libsass` should display correctly.

### Notify maintainers
@SuperSandro2000 looks like this might have to do with the change of `patchPhase` to `preConfig`. If I change it back locally, `sassc` gets the correct version number. Change: https://github.com/NixOS/nixpkgs/commit/3cc3a7626deb5da3dea74487f3f044512b977fc4#diff-bc626dc5ab638c35488c88505c2d58385e408b0bc6175f0d14fb149ba9ee52c4R14

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
/nix/store/xcmlbsqabmckx42p8w18ri5zq8v2iiav-stdenv-linux/setup: line 84: venvShellHook: command not found
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.7, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"nixos-22.05pre338278.b0bf5f888d3"`
 - channels(hackeryarn): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150611
