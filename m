From: "jonaslanglotz" <jonaslanglotz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: plausible
Date: Wed, 08 Mar 2023 17:51:50 +0000
Message-ID: <220178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220178
X-GitHub-Login: jonaslanglotz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build a system configuration with plausible as a service (I'm on NixOS 22.11)

### Build log
https://gist.github.com/jonaslanglotz/57e0dd20303ab4c3e6586a4ad96dc4ee

### Additional context
I'm new to Nix, so I can't make the changes myself, but I've analyzed the issue and have found the problem.

The issue is that when the package was made, nodejs included an older npm version (<9) which still had the `npm bin` command. This has been removed in newer nodejs versions however. This causes an error, because `npm bin` is used in the repository of plausible (atleast for the version that is pinned here). It can either be fixed by using an older nodejs package, using a newer version of the plausible repository or not using the deploy script from the repository and instead calling webpack manually using npm exec.

### Notify maintainers

Unfortunately, there are currently no maintainers. @Ma27 was originally a maintainer, but has removed himself.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.97, NixOS, 22.11 (Raccoon), 22.11.git.47c00341629M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(jonaslanglotz): `"home-manager"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220178
