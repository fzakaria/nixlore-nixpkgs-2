From: "mtalexan" <mtalexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `podman` package run-time requires `catatonit`, but isn't including it
Date: Thu, 13 Jul 2023 22:27:22 +0000
Message-ID: <243350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243350
X-GitHub-Login: mtalexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The (latest?) `podman` package now requires `catatonit` at run-time, but isn't including it in what's installed when the `podman` package installed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix profile install 'nixpkgs#podman'` (or equivalent `nix shell`, `nix develop`, `nix-shell`, or `nix-env`)
2. From within the environment, `podman run ...` any container
3. See Error

### Expected behavior
Installing `podman` gives a runnable `podman` program, excluding things that can't possibly be handled by nix (e.g. subuid, subgid, global container storage and registry config, etc).  
It shouldn't need running an extra `nix profile install 'nixpkgs#catatonit'` to make it runnable.

### Screenshots
N/A

### Additional context

Example error:
```
Error: container-init binary not found on the host: stat /usr/libexec/podman/catatonit: no such file or directory
```

### Notify maintainers

@zowoq 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
...snip...
- system: `"x86_64-linux"`
- host os: `Linux 5.15.0-76-generic, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.15.0`
- nixpkgs: `/nix/store/rspism4p5xvwms84p5wfsnj93c87avmf-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243350
