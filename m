From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman machine VM fails to start on MacOS due to gvproxy runtime path resolution
Date: Fri, 08 Oct 2021 23:33:16 +0000
Message-ID: <141041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141041
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On MacOS, `podman machine` manages the Linux VM used by `podman`. As part of that, the `gvproxy` binary is used to configure networking. https://github.com/containers/podman/pull/11449 introduced behavior which defers to a `containers.conf` file at runtime to decide in which paths to search for helper binaries like `gvproxy`.

From `man containers.conf`:
```txt
helper_binaries_dir=["/usr/libexec/podman", ...]

A is a list of directories which are used to search for helper binaries.

The default paths on Linux are:
- /usr/local/libexec/podman
- /usr/local/lib/podman
- /usr/libexec/podman
- /usr/lib/podman

The default paths on macOS are:
- /usr/local/opt/podman/libexec
- /opt/homebrew/bin
- /opt/homebrew/opt/podman/libexec
- /usr/local/bin
```

Although the derivation for podman includes `gvproxy` when on MacOS...
https://github.com/NixOS/nixpkgs/blob/f23731c7681a2aa74f5f8ac20363c8eb17ca148a/pkgs/applications/virtualization/podman/wrapper.nix#L22-L38

... the binary is not located in the paths where podman searches.

This can be fixed by adding the following to `$HOME/.config/containers/containers.conf`:
```txt
[engine]
  helper_binaries_dir = ["/nix/store/856hg1fhkikx4sinc8pd5q87k062zqpq-gvproxy-0.1.0/bin"]
```


### Steps To Reproduce
Steps to reproduce the behavior:
1. (on MacOS) `nix-env -iA nixos.podman`
2. `podman machine init && podman machine start`

### Expected behavior
`podman machine start` is able to start the VM without getting an error

### Notify maintainers
@adisbladis
@saschagrunert
@vdemeester
@zowoq

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(): `"darwin, nixpkgs-21.05.2521.7bbca9877ca"`
 - nixpkgs: `/Users//.nix-defexpr/channels/nixpkgs`
```

```txt
{ config, pkgs, ... }:

let
  unstable = import (builtins.fetchTarball https://github.com/nixos/nixpkgs/tarball/a506095ad24de8aeca3db4b058761779a034ed71) { config = config.nixpkgs.config; };
in
{
  environment.systemPackages = with pkgs;
    [
      unstable.podman
    ];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141041
