From: "keegandahm" <keegandahm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protobuf ignores arguments passed via override
Date: Fri, 06 Jan 2023 23:37:54 +0000
Message-ID: <209395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209395
X-GitHub-Login: keegandahm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`protobuf.override` ignores any arguments given to it, because all versions of it (e.g.: [3.21](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/development/libraries/protobuf/3.21.nix)) accept arguments that they don't pass to `callPackage`.

See my PR #209396 which fixes this.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Attempt to override protobuf: e.g. `protobuf.override { abseil-cpp = pkgs.abseil-cpp_202206; }`
2. Using `nix-store -q --tree`, observe that the given versions of overridden inputs are not used

### Expected behavior
Overridden arguments should be used.

### Additional context
I have an open PR #209396 to address this.

### Notify maintainers

@jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.20230104.e9ade2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(kdahm): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209395
