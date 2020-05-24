From: "NicolasGuilloux" <NicolasGuilloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sidequest No GSettings schemas
Date: Sun, 24 May 2020 15:05:22 +0000
Message-ID: <88781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88781
X-GitHub-Login: NicolasGuilloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I go in the "Install APK file from folder" tab on KDE, I get the following critical error and have SideQuest crashed. I tried on another desktop with the same configuration except Gnome installed on it and it works perfectly.

I use the 20.03 channel to install SideQuest

```sh
(sidequest:5848): GLib-GIO-ERROR **: 16:43:17.961: No GSettings schemas are installed on the system
 ```

**To Reproduce**
Steps to reproduce the behavior:
1. Use KDE plasma desktop environment
2. Start SideQuest
3. Click on the "Install APK file from folder" tab

**Expected behavior**
Should display a dialog to pick a file

**Screenshots**
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/4090627/82757177-037ccd80-9ddf-11ea-93d5-648b5bde41d4.png)
![image](https://user-images.githubusercontent.com/4090627/82757194-15f70700-9ddf-11ea-93be-badba1172887.png)


**Additional context**
I installed SideQuest using Home Manager from the main nixos configuration.

```nix
{ config, lib, pkgs, ... }:
{
	home-manager.users.nover = {
		# Packages
		home.packages = with pkgs; [
			sidequest
			discord
			simplenote
			steam
			minecraft
		];
	};
}
```

**Notify maintainers**
@joepie91 @rvolosatovs 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.41, NixOS, 20.03.1950.48723f48ab9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(nover): `"home-manager-20.03, nixos-20.03.1950.48723f48ab9, nixos-unstable-20.09pre226148.0f5ce2fac0c"`
 - channels(root): `"nixos-20.03.1950.48723f48ab9, home-manager-20.03, nixos-unstable-20.09pre226148.0f5ce2fac0c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88781
