From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ability to intermix impurely installed VSCode extensions with vscode-with-extensions/vscode-extensions.* packages
Date: Sun, 17 Apr 2022 23:38:08 +0000
Message-ID: <169126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169126
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'd like to be able to install [Live Share](https://marketplace.visualstudio.com/items?itemName=MS-vsliveshare.vsliveshare) without having to use `vscode-with-extensions` to explicitly declare all extensions the I use. Using `vscode-with-extensions` is extremely annoying, I don't want to have to restart my VSCode every time I install or remove an extensions. I prefer the impure way when they just work already. It'd be nice if I could just grab extensions that require fixes to work (like live share) from the `vscode-extensions.*` packages and use them in my current installation. For now I'm just getting the output path of the Live Share extension from Nixpkgs and symlinking it to my home folder:
```console
$ env NIXPKGS_ALLOW_UNFREE=1 nix show-derivation --impure nixpkgs#vscode-extensions.ms-vsliveshare.vsliveshare | jq -r '.[].outputs.out.path'
/nix/store/gdj9l1pxgfy8zb9vycghijm5ahhpj1kz-vscode-extension-ms-vsliveshare-vsliveshare-1.0.5043
$ trash ~/.vscode/extensions/ms-vsliveshare.vsliveshare-*
$ ln -s /nix/store/gdj9l1pxgfy8zb9vycghijm5ahhpj1kz-vscode-extension-ms-vsliveshare-vsliveshare-1.0.5043/share/vscode/extensions/ms-vsliveshare.vsliveshare/ ~/.vscode/extensions/ms-vsliveshare.vsliveshare-1.0.5527
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install [Live Share](https://marketplace.visualstudio.com/items?itemName=MS-vsliveshare.vsliveshare)
2. Join collaboration session
3. Observe error when running extension

### Expected behavior
Should be able to use `vscode-with-extensions` in addition to plugins installed impurely

### Notify maintainers
@jraygauthier @deviant @eadwu @synthetica @maxeaubrey @bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05.20220330.710fed5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220401_bf48959`
 - channels(root): `"nixos"`
 - channels(somebody): `"hm-21.05.tar.gz, home-manager-21.05.tar.gz, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169126
