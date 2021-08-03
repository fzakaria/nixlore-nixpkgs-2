From: "treed" <treed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openscad fails to build on Darwin
Date: Tue, 03 Aug 2021 06:20:26 +0000
Message-ID: <132500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132500
X-GitHub-Login: treed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Attempting to install (build, because not cached) openscad on Darwin fail with an error

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.openscad`

### Expected behavior

OpenSCAD is installed

### Screenshots

Probably not worth a screenshot, but the operative text is:

rmdir: failed to remove '/nix/store/c0a565jpr314gq6imw2ldrn98d3h6vzj-openscad-2021.01/share/openscad': Directory not empty

### Additional context

This appears to be extra commands run as post-install specifically for Darwin.

### Notify maintainers

@bjornfor @gebner

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(treed): `"home-manager, nixpkgs-21.11pre304227.ecaf3da9340, unstable-21.11pre304227.ecaf3da9340"`
 - nixpkgs: `/Users/treed/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: openscad
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132500
