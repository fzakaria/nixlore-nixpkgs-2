From: "dcbaker" <dcbaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.ms-python from unstable cannot be built due to too new lttng-ust
Date: Fri, 10 Sep 2021 19:58:45 +0000
Message-ID: <137314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137314
X-GitHub-Login: dcbaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
vscode-extensions.ms-python fails to build from unstable, as it requires liblttng-ust.so.0, but the latest version of the lttng-ust derivation (2.13.0) provides only liblttng-ust.so.1, and patchelf fails to to fix up the binaries from the vscode extension.

### Steps To Reproduce
Steps to reproduce the behavior:
1. attempt to build vscode-extensions.ms-python from unstable

### Expected behavior
Package builds

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@jraygauthier
@bjornfor 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.1, NixOS, 21.05.3001.12eb1d16ae3 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-unstable-21.11pre313614.09cd65b33c5, home-manager-21.05, nixos-21.05.3001.12eb1d16ae3, nixos-hardware"`
 - channels(dylan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137314
