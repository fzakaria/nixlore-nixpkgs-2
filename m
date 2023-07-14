From: "Techcraft7" <Techcraft7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCode/VSCodium uses wrong desktop icon on Budgie NixOS
Date: Fri, 14 Jul 2023 16:57:15 +0000
Message-ID: <243513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243513
X-GitHub-Login: Techcraft7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
VSCode/VSCodium's desktop icon (specified in the `.desktop` file) is set to `code`.
On the `Qogir-dark` icon theme (the default dark icon theme that comes with Budgie desktop on NixOS), this makes it look like a generic text editor, and not the respective application.

The issue appears to arise from how both apps use the same desktop files that were inherited from `applications/editors/vscode/generic.nix`:
- [`desktopItem.icon`](https://github.com/NixOS/nixpkgs/blob/4fae5e769a2f5ddd313e9bf27de791a2f6a9f941/pkgs/applications/editors/vscode/generic.nix#L54)
- [`urlHandlerDesktopItem.icon`](https://github.com/NixOS/nixpkgs/blob/4fae5e769a2f5ddd313e9bf27de791a2f6a9f941/pkgs/applications/editors/vscode/generic.nix#L64)

### Steps To Reproduce
1. Install NixOS w/ Budgie desktop
2. Set Icon theme to Qogir/Qogir-dark
3. Install VSCodium/VSCode
4. Check app list

### Expected behavior
- VSCode should use the icon `vscode`
- VSCodium should use the icon `vscodium`

### Screenshots
![broken-icon](https://github.com/NixOS/nixpkgs/assets/35858721/fd0c2780-02fe-4abf-900c-547523f302e0)

### Additional context
My NixOS install is running in a VMWare VM.

### Notify maintainers

#### VSCode
@eadwu 
@Synthetica9 
@maxeaubrey 
@bobby285271 
#### VSCodium
@Synthetica9 
@turion 
@bobby285271

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.05 (Stoat), 23.05.1272.ecb441f2206`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243513
