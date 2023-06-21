From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSEnv mounts /nix/store read-only and prevents FHS-installers from running.
Date: Wed, 21 Jun 2023 15:49:13 +0000
Message-ID: <239017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239017
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`buildFHSEnv` mounts /nix/store read-only, so we can't use an FHS environment inside a derivation to produce an output inside /nix/store. This is the case, for instance, when running a proprietary installer that requires an FHS environment. `buildFHSEnvChroot` still works though.

Please see https://github.com/clefru/nur-packages/blob/master/pkgs/ib-tws/default.nix#L28 for my main motivation.

### Steps To Reproduce
```
{ pkgs ? import <nixpkgs> {} }:
with pkgs;
stdenv.mkDerivation {
  name = "my-foo-installer";
  phases = [ "installPhase" ];
  installPhase = ''
    echo "Running foo..."
    ${buildFHSEnvChroot { name = "fhs"; }}/bin/fhs ${pkgs.writeShellScript "okay" ''
    mkdir -p $out/works && echo "buildFHSEnvChroot worked"
''}
    ${buildFHSEnv { name = "fhs"; }}/bin/fhs ${pkgs.writeShellScript "fail" ''
    mkdir -p $out/fails && echo "buildFHSEnv worked"
''}
  '';
}
```
### Expected behavior
`buildFHSEnv` should support installers (used inside a derivation builder script) that require an FHS environment.

### Notify maintainers
@Atemu

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.117, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-hardware"`
 - channels(clemens): `""`
 - nixpkgs: `/nix/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239017
