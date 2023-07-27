From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scdoc does not work as `nativeBuildInputs` with `strictDeps = true`
Date: Thu, 27 Jul 2023 02:17:08 +0000
Message-ID: <245645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245645
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

While updating yambar I tried to enable strictDeps. However the meson configure phase failed to find scdoc.
I fixed this by changing it from `nativeBuildInputs` to `buildInputs`

https://github.com/NixOS/nixpkgs/pull/245643

### Steps To Reproduce
Steps to reproduce the behavior:

1. put scdoc as a nativeBuildInput instead of buildInput
2. build yambar
3. wait for the complains of Meson...

### Expected behavior

scdoc should be found

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.11 (Tapir), 23.11.20230720.2d82894`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245645
