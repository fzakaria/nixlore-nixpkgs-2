From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: existing `/etc/sub*id` incorrectly updated by `nixos-rebuild switch` when `users.users.*.subUidRanges` and `users.users.*.subGidRanges` are explicitly set
Date: Wed, 19 Jan 2022 09:07:13 +0000
Message-ID: <155581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155581
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

`/etc/subuid` and `/etc/subgid` are incorrectly updated by `nixos-rebuild switch` when `users.users.*.subUidRanges` and `users.users.*.subGidRanges` are explicitly set, which leads to users having multiple entries with different values in these files after a rebuild, ultimately leading to failing `podman` execution.

### Steps To Reproduce
Steps to reproduce the behavior:
1. observe pre-existing `/etc/sub*id` files with IDs defined for the "normal users" defined in `users.users.*`
2. add definitions `users.users.*.sub*idRanges` for said users to enforce explicitly defined IDs also for new users
3. `sudo nixos-rebuild switch`
4. observe double entries for each defined user in `/etc/sub*id` with different IDs and failing userspace execution of `podman run`

### Expected behavior

Declarative definition of `users.users.*.sub*idRanges` **replaces** corresponding values in `/etc/sub*id` instead of **adding** them

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.10, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"home-manager-21.11, musnix, nixos-21.11.335331.8a70a6808c8"`
 - channels(mirko): `"home-manager-21.11"`
 - channels(bjoern): `"home-manager-21.11"`
 - channels(uemit): `"home-manager-21.11"`
 - channels(jeroen): `"home-manager-21.11, unstable-22.05pre336340.cdaa4ce25b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155581
