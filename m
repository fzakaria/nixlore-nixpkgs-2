From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: eamodio.gitlens can't load icons
Date: Fri, 24 Feb 2023 14:08:04 +0000
Message-ID: <218031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218031
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In VSCode (and Codium), the extension `eamodio.gitlens` is unable to load icons, and uses generic rectangles instead.
Opening VSCode/Codium with `--verbose` shows:
```
vscode-file: Refused to load resource /nix/store/wls3y80nfld9hln166zw0b1rhssj5wyk-vscode-extension-eamodio-gitlens-2022.12.604/share/vscode/extensions/eamodio.gitlens/dist/glicons.woff2 from vscode-file: protocol (original URL: vscode-file://vscode-app/nix/store/wls3y80nfld9hln166zw0b1rhssj5wyk-vscode-extension-eamodio-gitlens-2022.12.604/share/vscode/extensions/eamodio.gitlens/dist/glicons.woff2)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p "vscode-with-extensions.override {vscodeExtensions = [vscode-extensions.eamodio.gitlens];}"`
2. Open `code`.
3. You can see that what are supposed to be GitLens icons are rectangles instead.

### Expected behavior
GitLens should load the icons correctly.

### Screenshots
EDIT: Instead of rectangles, the icons are invisible now.

![image](https://user-images.githubusercontent.com/40663462/221197829-4b01fbdb-a208-49f1-b9ca-2908f32ea2c3.png)
![image](https://user-images.githubusercontent.com/40663462/221198068-8e847aef-c77f-4918-8544-056fe9d5c504.png)

### Additional context
Bug also happens with the extension fetched from https://github.com/nix-community/nix-vscode-extensions (both from vscode-marketplace and open-vsx).

The bug doesn't reproduce with `vscode-fhs`.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12-zen1, NixOS, 23.05 (Stoat), 23.05.20230223.03fb722`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218031
