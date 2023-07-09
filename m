From: "fleimgruber" <fleimgruber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jabref (regression): File open dialog results in crash due to missing GSettings schema path
Date: Sun, 09 Jul 2023 17:09:42 +0000
Message-ID: <242505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242505
X-GitHub-Login: fleimgruber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Regression: File open dialog again results in crash due to missing GSettings schema path. This was previously reported in #184857 and fixed in #185019.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `jabref`
2. Click on "Open library" icon
3. `(java:50027): GLib-GIO-ERROR **: 18:57:30.160: No GSettings schemas are installed on the system`

### Expected behavior
File open dialog opens.

### Notify maintainers
@linsui @gebner 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.05 (Stoat), 23.05.1532.aed4b19d312`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(fps): `"nixgl"`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242505
