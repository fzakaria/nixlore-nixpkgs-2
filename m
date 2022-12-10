From: "lilacLunatic" <lilacLunatic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: configure.sh: Can not find 'ldd'.
Date: Sat, 10 Dec 2022 03:13:36 +0000
Message-ID: <205400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205400
X-GitHub-Login: lilacLunatic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon starting the `github-runner` service with no extra packages set, the runner configuration fails with `Can not find 'ldd'. Please install 'ldd' and try again.`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the github-runner option in your system configuration;
2. Set up the self-hosted runner for the corresponding repo;
3. Rebuild the system. 

### Expected behavior
The runner would configure and work as normal if set up correctly.

### Additional context
Adding `glibc` to the list of `extraPackages` results in the expected behavior.

### Notify maintainers
@veehaitch @newam @kfollesdal @aanderse

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75-xanmod1, NixOS, 22.11 (Raccoon), 22.11.740.7a6a010c3a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-unstable"`
 - channels(rr): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205400
