From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-fhs not working with settings sync provided by vscode
Date: Fri, 07 Apr 2023 00:24:37 +0000
Message-ID: <225079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225079
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am installing vscode-fhs with `environment.systemPackages = with pkgs;` (NixOS with Gnome installed from the graphical ISO installer), and once I open the editor, I try to set up "settings sync" within VSCode. I can log in. But once the sync happens, it only brings down 17 of 79 extensions and a tiny subset of my settings file.

My understanding is that this should work, as I reached out to a few friends using vscode-fhs on NixOS. I have tried removing the application, and all the settings, but the behaviour comes back upon re-install.

I am trying to get this to work as I have other systems that do not use nix on them.

![image](https://user-images.githubusercontent.com/10782881/230514985-08fa31ad-15ce-494e-90c8-fc4c4995e5d9.png)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Fresh install of ISO
2. Add
```
  environment.systemPackages = with pkgs; [
    vscode-fhs
  ];
```
3. Open vscode
4. Navigate to the settings sync setup and log in (using chrome as the browser)
5. `ctrl-shift-p` and make the settings sync
6. wait for a time, and check settings and extensions

### Expected behaviour

I expect my entire list of installed extensions and settings to appear on my new instance of vscode.

### Notify maintainers

@eadwu @Synthetica9 @maxeaubrey @bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.20, NixOS, 23.05 (Stoat), 23.05.20230321.19cf008`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Thanks for the assist!!!!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225079
