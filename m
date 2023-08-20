From: "larsivi" <larsivi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pnpm detects a node version different from the one in the shell
Date: Sun, 20 Aug 2023 21:40:33 +0000
Message-ID: <250427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250427
X-GitHub-Login: larsivi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have a shell.nix that installs nodejs_18 and nodePackages_latest.pnpm

When running nix-shell I have the correct version of node (18.17.1) and the noted version of pnpm (not the actual latest, but a recent one). In one of the packages in the pnpm workspace, engine is specified as 18.

Running pnpm install gives me the warning:
modules/foo                         |  WARN  Unsupported engine: wanted: {"node":"18"} (current: {"node":"v20.5.1","pnpm":"8.5.1"})

I don't know where the 20.5.1 comes from, it is not explicitly part of any of my environments.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a pnpm managed project where at least one package has "engines": { "node": "18" } in package.json
2. Have a nix-shell with nodejs_18 and nodePackages_latest.pnpm
3. Run pnpm install

### Expected behavior
No warning about node versions

### Notify maintainers
@happysalada

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
[nix-shell:~/code/foo]$ nix-shell -p nix-info --run "nix-info -m"
Make some Foo
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.05 (Stoat), 23.05.2918.4cdad15f34e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250427
