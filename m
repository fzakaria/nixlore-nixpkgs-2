From: "sleiner" <sleiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: helmfile does not recognize helm plugins
Date: Wed, 22 Feb 2023 23:15:26 +0000
Message-ID: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768
X-GitHub-Login: sleiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to use [helmfile](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/cluster/helmfile/default.nix#L32) from `nixos-unstable` (d0d55259081f0b97c828f38559cad899d351cad1 to be exact) with [environment secrets](https://helmfile.readthedocs.io/en/latest/#environment-secrets), helmfile will complain about a missing secrets plugin, even though it was installed with nix.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create three files:
    - **shell.nix**:
      ```nix
      { pkgs ? import <nixpkgs> {} }:
      pkgs.mkShell {
        buildInputs = [
          (pkgs.wrapHelm pkgs.kubernetes-helm {
            plugins = [
              pkgs.kubernetes-helmPlugins.helm-diff
              pkgs.kubernetes-helmPlugins.helm-secrets
            ];
          })
          pkgs.helmfile
        ];
      ```
    - **helmfile.yaml**
      ```yaml
      # This file is incomplete and foo.yaml will not contain valid secrets.
      # It works to reproduce this bug though :-)
      environments:
        default:
          secrets:
            - foo.yaml
      ```
    - **foo.yaml**: empty

2. Enter the developer shell: `$ nix-shell`
3. Ensure the plugins are installed `$ helm plugin list`
4. `$ helmfile apply`

### Expected behavior
In the case above, helmfile executes `helm secrets dec foo.yaml` (which would still fail).
However, actually we get as output:
```
Decrypting secret /some/path/helmfile/foo.yaml
plugin secrets not installed
plugin secrets not installed
in ./helmfile.yaml: failed to read helmfile.yaml: failed loading environment secrets with 1 errors
```
### Additional context
In version 0.146.0, [helmfile has introduced a check for plugin versions](https://github.com/helmfile/helmfile/pull/360/files#diff-cc23d827ce15a3ce002578cc0b18d846fd3614d59ac080c703bdd17881466795R89) which uses helm's Go API directly (instead of calling the `helm` binary). I suspect that the `helmfile` binary does not know about the helm plugins directory set up by nix (as opposed to the `helm` binary, which is [wrapped by nix](https://github.com/NixOS/nixpkgs/blob/988cc958c57ce4350ec248d2d53087777f9e1949/pkgs/applications/networking/cluster/helm/wrapper.nix)).

### Notify maintainers
@kliu128
@yurrriq

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.3.0, macOS `
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217768
