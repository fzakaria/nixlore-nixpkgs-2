From: "dantefromhell" <dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-fhs: GitHub login is broken
Date: Mon, 26 Dec 2022 18:13:12 +0000
Message-ID: <207855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207855
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
VSCode dialogs allow login to GitHub for builtin feature "Settings Sync" and the "GitHub Pull Requests and Issues" extension (extensionID GitHub.vscode-pull-request-github).

When attempting to login to either of those "Signing in to github.com" VScode notification is shown but no further steps are possible.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `vscode-fhs` from unstable version 1.74.2
2. Install "GitHub Pull Requests and Issues" extension (extensionID GitHub.vscode-pull-request-github)
3. Attempt to log into GitHub with either the Settings Sync or GitHub PR/ Issue module

### Expected behavior
For Settings Sync (as described in [1]) a Browser window with the GitHub web page should open.

[1] https://code.visualstudio.com/docs/editor/settings-sync#_turning-on-settings-sync

### Screenshots
n/a

### Additional context

In both cases, the following log output from `vscode --verbose` is printed:
```
[20:1226/180556.146882:INFO:CONSOLE(616)] "%cTRACE color: #888 Settings Sync: Updated accounts for github", source: vscode-file://vscode-app/nix/store/ljzpksagbaf7f8l96bzmxw2chrgalj7p-vscode-1.74.2/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (616)
/nix/store/h3dwyhxyswzr8vkdchiqzdf7s8rlc4if-bash-5.1-p16/bin/sh: error while loading shared libraries: __vdso_gettimeofday: invalid mode for dlopen(): Invalid argument
```

### Notify maintainers
@eadwu @synthetica @maxeaubrey @bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
pre-commit-hooks.nix: hooks up to date
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.82, NixOS, 22.05 (Quokka), 22.05.4487.7b9eeb856cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixpkgs-unstable"`
 - channels(dante): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207855
