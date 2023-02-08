From: "asininemonkey" <asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman: missing 'newuidmap' dependency
Date: Wed, 08 Feb 2023 16:16:02 +0000
Message-ID: <215332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215332
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The user `podman.socket` is not being created due to the following error in the `podman.service`:

```console
Error: command required for rootless mode with multiple IDs: exec: "newuidmap": executable file not found in $PATH
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `podman`
2. Try and connect to `/run/user/$(id --user)/podman/podman.sock`:

```console
Cannot connect to the Docker daemon at unix:///run/user/1000/podman/podman.sock. Is the docker daemon running?
```

### Expected behavior
Connection to `/run/user/$(id --user)/podman/podman.sock`

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
On my particular system `podman` has been installed via the use of `virtualisation.oci-containers.containers` deploying 3 containers at the system level. These function as expected.

### Notify maintainers
@pennae @zowoq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7, NixOS, 22.11 (Raccoon), 22.11.1895.ab1254087f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(jcardoso): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215332
