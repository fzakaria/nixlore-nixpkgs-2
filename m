From: "jesskay" <jesskay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xivlauncher: closure does not include aria2
Date: Tue, 07 Mar 2023 22:22:46 +0000
Message-ID: <220065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220065
X-GitHub-Login: jesskay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite being referenced by the aria2c path patching step, xivlauncher's closure (as seen by running `nix path-info -rsSh nixpkgs#xivlauncher`) does not contain aria2, allowing it to be garbage collected if nothing else on the system requires it, breaking patch downloads if that happens.

Steps to reproduce the behavior:
1. Install xivlauncher into a profile.
2. Verify that patch downloads work.
3. Manually garbage collect the store, or wait until after an automatic collection.
4. Patch downloads now fail with an "path not found" error for aria2c.

Workaround: Install aria2c to a profile explicitly, to ensure that it has a GC root.

(ping @sersorrel @witchof0x20 per bug template instructions)

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.96, NixOS, 22.11 (Raccoon), 22.11.20230228.d70f5cd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220065
