From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SpamAssassin broken due to failures when compiling rules
Date: Thu, 09 Feb 2023 08:08:34 +0000
Message-ID: <215463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215463
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

SpamAssassin generates and compiles C code from anti-spam rules. This currently fails because the generated code makes use of the `crypt` function, which is not available during the rule compilation process.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the SpamAssassin service
2. Observe that sa-update.service fails with the error message: `fatal error: cryp t.h: No such file or directory`
3. Observe that, consequently, spamd.service will not function.

Alternatively, the error can also be observed by invoking `sa-compile` directly.

### Expected behavior
sa-update.service succeeds

### Notify maintainers

@qknight
@alyssais

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.9, NixOS, 22.11 (Raccoon), 22.11.20230203.f7543a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `""`
 - channels(seb): `""`
 - nixpkgs: `/etc/nixpkgs/channels/stable`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215463
