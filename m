From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: YouCompleteMe fails on darwin with programs.vim.plugins
Date: Mon, 15 Feb 2021 22:53:59 +0000
Message-ID: <113238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113238
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
YouCompleteMe fails on darwin with programs.vim.plugins

**To Reproduce**
```
programs.vim.enable = true;
programs.vim.plugins = with pkgs.vimPlugins; [
  YouCompleteMe
];
```
**Expected behavior**
Plugin installed and working

**Screenshots**
```
darwin-rebuild switch --show-trace                                                                                                                                                            ~
building the system configuration...
error: while evaluating the attribute 'activationScript' of the derivation 'darwin-system-21.03pre269455.3155a9e966a+darwin4.0000000' at /nix/store/mvaxd88862wfnlgzqj7qsck0cgikkrxk-darwin/darwin/modules/system/default.nix:74:7:
while evaluating the attribute 'activationScripts.script.text' at undefined position:
while evaluating 'g' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:139:72, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:512:9:
while evaluating the option `system.activationScripts.script.text':
while evaluating the attribute 'mergedValue' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:544:5:
while evaluating the attribute 'values' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:538:9:
while evaluating the attribute 'values' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:637:7:
while evaluating anonymous function at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:524:28, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:524:17:
while evaluating definitions from `/nix/store/mvaxd88862wfnlgzqj7qsck0cgikkrxk-darwin/darwin/modules/system/activation-scripts.nix':
while evaluating 'dischargeProperties' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:596:25, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:525:137:
while evaluating the attribute 'value' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:379:44:
while evaluating the attribute 'activationScripts.applications.text' at undefined position:
while evaluating 'g' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:139:72, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:512:9:
while evaluating the option `system.activationScripts.applications.text':
while evaluating the attribute 'mergedValue' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:544:5:
while evaluating the attribute 'values' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:538:9:
while evaluating the attribute 'values' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:637:7:
while evaluating anonymous function at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:524:28, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:524:17:
while evaluating definitions from `/nix/store/mvaxd88862wfnlgzqj7qsck0cgikkrxk-darwin/darwin/modules/system/applications.nix':
while evaluating 'dischargeProperties' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:596:25, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:525:137:
while evaluating the attribute 'value' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/modules.nix:379:44:
while evaluating the attribute 'passAsFile' of the derivation 'system-applications' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'passAsFile' of the derivation 'vim' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'text' of the derivation 'vim' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating 'rcOption' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:376:21, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:379:33:
while evaluating 'optionalString' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/strings.nix:202:5, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:376:27:
while evaluating the attribute 'text' of the derivation 'vimrc' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating 'vimrcContent' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:186:18, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:354:44:
while evaluating 'optionalString' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/strings.nix:202:5, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:245:17:
while evaluating 'concatMapStrings' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/lib/strings.nix:53:25, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:269:11:
while evaluating 'findDependenciesRecursively' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:177:33, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:252:19:
while evaluating 'transitiveClosure' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:172:23, called from /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:177:42:
while evaluating 'pluginToDrv' at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:158:31, called from undefined position:
attribute 'vimplugin-YouCompleteMe-2021-02-07' missing, at /nix/store/r0s01vbhnmpc1s1w81sbq2gp22js7kbb-nixpkgs-21.03pre269455.3155a9e966a/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:164:11
```
**Additional context**
The documentation for vim is very confusing. I have no idea how I'm supposed to set it up because there seem to be about 4 different ways that are all mixed together on the wiki page, the manual appendix says use `programs.vim`, which doesn't seem to work, vim-utils.nix says to use vim_configurable, and home-manager on its github page says there's a long involved process, but one of the linked instructions just does `program.home-manager.enable`, which doesn't seem to work.

**Notify maintainers**

@lovek323 @equirosa

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(spease): `"darwin, nixpkgs-21.03pre269485.a58a0b5098f"`
 - channels(root): `"darwin, nixpkgs-21.03pre269455.3155a9e966a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113238
