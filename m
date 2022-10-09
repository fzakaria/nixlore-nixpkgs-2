From: "justsomehumanbeing" <justsomehumanbeing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimHugeX behaves differently in nix-shell than if declared in configuration.nix
Date: Sun, 09 Oct 2022 22:11:13 +0000
Message-ID: <195291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195291
X-GitHub-Login: justsomehumanbeing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I run 
`nix-shell -p vimHugeX`
and then `vim` I can access the X clipboard.
In particular the vim command `"+p` works.

Now If I declare `vimHugeX` as to be installed in `configuration.nix`,
e.g. `environment.systemPackages = with pkgs; [ vimHugeX ];`
and open `vim` then I can not access the clipboard.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the following minimal `configuration.nix`:
```
{ config, pkgs, ... }:

{
	imports =
		[ # Include the results of the hardware scan.
		  ./hardware-configuration.nix
		];

	# Bootloader.
	boot.loader.grub.enable = true;
	boot.loader.grub.device = "/dev/sda";
	boot.loader.grub.useOSProber = true;

	# Select internationalisation properties.
	i18n.defaultLocale = "en_US.utf8";

	# Configure console keymap
	console.keyMap = "de";

	# Define a user account. Don't forget to set a password with ‘passwd’.
	users.users.user=
	{
		isNormalUser = true;
		description = "User";
		extraGroups = [ "networkmanager" "wheel" ];
		packages = with pkgs; [];
	};


	
	environment.systemPackages = with pkgs; [
			 vimHugeX
			 git
	];




	############# X SERVER ###############
	services.xserver.enable = true;
	services.xserver.libinput.enable = true; #enable touchpad
	services.xserver.windowManager.i3.package = pkgs.i3-gaps; #use i3 as i3-gaps
	services.xserver.windowManager.i3.enable = true; #use i3wm
	services.xserver.displayManager.lightdm.enable = true; #use lightdm
	services.xserver.autorun = true; #autostart xserver when booting
}

```
3. Open `vim` and type `"+`.
Observe that the command is aborted as soon as the `+` is typed.
4. Compare with the behavior of `vim` in `nix-shell -p vimHugeX`

### Expected behavior
`vim` should behave the same in both situations.
In both cases I want `vim` to be able to access the X clipboard.


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.71, NixOS, 22.05 (Quokka), 22.05.3475.ed9b904c5eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195291
