From: "tcmal" <tcmal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.matklad.rust-analyzer broken
Date: Sun, 20 Jun 2021 16:12:23 +0000
Message-ID: <127577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127577
X-GitHub-Login: tcmal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

rust-analyzer extension will not load, due to folder(s) missing from recent builds

**To Reproduce**
Steps to reproduce the behavior:

1. Install VSCode with above extension
2. Start VSCode
3. Dev console shows:

```
Activating extension 'matklad.rust-analyzer' failed: Cannot find module '/nix/store/b005fza53z2qapyjdxgzbn5kgcivk6rd-vscode-extensions/share/vscode/extensions/matklad.rust-analyzer/out/src/main'
Require stack:
- /nix/store/gdzyg1lc5rxvm3rghnc3anjip5h5bn2q-vscode-1.57.1/lib/vscode/resources/app/out/vs/loader.js
- /nix/store/gdzyg1lc5rxvm3rghnc3anjip5h5bn2q-vscode-1.57.1/lib/vscode/resources/app/out/bootstrap-amd.js
- /nix/store/gdzyg1lc5rxvm3rghnc3anjip5h5bn2q-vscode-1.57.1/lib/vscode/resources/app/out/bootstrap-fork.js.
$onExtensionActivationError @ mainThreadExtensionService.ts:95
```

4. Commands, autocomplete, etc, not available

**Expected behavior**

Extension loads and functions normally

**Additional context**

The `out` folder & `src` folder are missing from the package:

```
$ ls /nix/store/jnd0px3hv51k07w5hr2jz35s1sf1fb0f-vscode-extension-rust-analyzer-2021-06-07/share/vscode/extensions/matklad.rust-analyzer
icon.png  language-configuration.json  package.json  package-lock.json  ra_syntax_tree.tmGrammar.json  README.md
```

[Relevant package build](https://hydra.nixos.org/build/145467738). It seems like this is a problem from 2021-06-07 onwards.

**Notify maintainers**

@oxalica

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.11pre296557.33d42ad7cf2 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre296557.33d42ad7cf2, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: vscode-extensions.matklad.rust-analyzer
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127577
