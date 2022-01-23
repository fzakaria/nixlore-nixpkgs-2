From: "lithdew" <lithdew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-fhs cannot be installed on aarch64-linux
Date: Sun, 23 Jan 2022 01:31:47 +0000
Message-ID: <156244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156244
X-GitHub-Login: lithdew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`vscode-fhs` and `vscode-fhsWithPackages` can not be installed on aarch64-linux.

### Steps To Reproduce
Steps to reproduce the behavior:
```console
# nix-shell -p vscode-fhs --show-trace
```

### Expected behavior
That `vscode-fhs` may be installed on aarch64-linux. The following command which install vscode without fhs works:
```console
# nix-shell -p vscode
```

### Screenshots
```console
# nix-shell -p vscode-fhs --show-trace
error: while evaluating the attribute 'buildInputs' of the derivation 'shell' at /nix/store/7l3m5xrnqsaph7463ifmwvvalpg369fm-nixos-22.05pre347735.fc4148a47fa/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'buildCommand' of the derivation 'code' at /nix/store/7l3m5xrnqsaph7463ifmwvvalpg369fm-nixos-22.05pre347735.fc4148a47fa/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'text' of the derivation 'code' at /nix/store/7l3m5xrnqsaph7463ifmwvvalpg369fm-nixos-22.05pre347735.fc4148a47fa/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating 'bwrapCmd' at /nix/store/7l3m5xrnqsaph7463ifmwvvalpg369fm-nixos-22.05pre347735.fc4148a47fa/nixos/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix:100:14, called from /nix/store/7l3m5xrnqsaph7463ifmwvvalpg369fm-nixos-22.05pre347735.fc4148a47fa/nixos/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix:179:35:
while evaluating the attribute 'buildCommand' of the derivation 'code-fhs' at /nix/store/7l3m5xrnqsaph7463ifmwvvalpg369fm-nixos-22.05pre347735.fc4148a47fa/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'passAsFile' of the derivation 'code-usr-target' at /nix/store/7l3m5xrnqsaph7463ifmwvvalpg369fm-nixos-22.05pre347735.fc4148a47fa/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'passAsFile' at /nix/store/7l3m5xrnqsaph7463ifmwvvalpg369fm-nixos-22.05pre347735.fc4148a47fa/nixos/pkgs/build-support/buildenv/default.nix:77:5:
while evaluating the attribute 'buildCommand' of the derivation 'glibc-multi-2.33-59' at /nix/store/7l3m5xrnqsaph7463ifmwvvalpg369fm-nixos-22.05pre347735.fc4148a47fa/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7:
i686 Linux package set can only be used with the x86 family.
```

### Notify maintainers

@eadwu @Synthetica9 @maxeaubrey @bobby285271

### Metadata
```console
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.16, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-22.05pre347735.fc4148a47fa"`
 - channels(lith): `"nixpkgs-22.05pre346530.f3d9d4bd898"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156244
