From: "dustinlacewell" <dustinlacewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCode Javascript Debugger EACCESS Issue
Date: Mon, 19 Jul 2021 02:24:17 +0000
Message-ID: <130590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130590
X-GitHub-Login: dustinlacewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
VSCode JS debugging no longer works due to a copyfile access issue. It works the very first time, but it appears to  copy a file from the nix store to a configuration location in the user home directory. However, on subsequent attempts, it can no longer execute that copy since the destination file already exists and retained the read-only permissions from the store.

```
Error activating auto attach: Error: EACCES: permission denied, copyfile '/nix/store/s81m8m4p355x54snv6fnc56pw75vlprs-vscode-1.58.0/lib/vscode/resources/app/extensions/ms-vscode.js-debug/src/bootloader.bundle.js' -> '/home/ldlework/.config/Code/User/workspaceStorage/ed6365eb04d72d5abb85f7871ffb763d/ms-vscode.js-debug/bootloader.js'
```

**To Reproduce**
Steps to reproduce the behavior:
- Update to 1.58.2
- Use VSCode to attach to a node process 
- Detach
- Attempt to attach again

**Expected behavior**
The file should be copied with writable permissions so that subsequent uses do not fail.

**Additional context**
It's possible this is only a problem when utilizing VSCode workspace feature.

**Notify maintainers**
@eadwu @synthetica @maxeaubrey

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.11.git.53079ed9131 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"home-manager"`
 - channels(ldlework): `""`
 - nixpkgs: `/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130590
