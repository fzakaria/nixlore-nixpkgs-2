From: "piousdeer" <piousdeer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?bottles:_creating_a_non-custom_bottle_gets_stuck_on_"Setting_Wi?= =?utf-8?q?ndows_version=E2=80=A6"?=
Date: Mon, 04 Apr 2022 13:28:30 +0000
Message-ID: <167179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167179
X-GitHub-Login: piousdeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Creating a "gaming" or an "application" bottle gets stuck on "Setting Windows version…"

What Bottles shows:
```
Generating bottle configuration…
The WINE config is being updated…
WINE config updated!
Running as Flatpak, sandboxing userdir…
Sandboxing userdir…
Setting Windows version…
```
Command line log:
```
(14:26:53) INFO Performing Bottles checks... 
(14:26:53) INFO Dxvks found:
	 - dxvk-1.10.1
 
(14:26:53) INFO Vkd3ds found:
	 - vkd3d-proton-2.6
 
(14:26:53) INFO Nvapis found:
	 - dxvk-nvapi-v0.5.3
 
(14:26:53) INFO Latencyflexs found:
	 - latencyflex-v0.1.0
 
(14:26:53) INFO Runners found:
	 - sys-wine-7.0
	 - caffe-7.5
 
(14:26:54) INFO Bottles Started! 
(14:27:08) INFO Generating bottle configuration… 
(14:27:08) INFO Using WINE Runtime tool -- send_status(-i) 
wineserver: using server-side synchronization.
wine: could not load kernel32.dll, status c0000135
(14:27:09) INFO Setting Windows version… 
(14:27:09) INFO Removing Value: [HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion] from Key: [SubVersionNumber] in games registry 
(14:27:09) INFO Using WINE Registry CLI -- remove
0078:err:environ:run_wineboot boot event wait timed out
wine: could not load kernel32.dll, status c0000135
(14:32:09) INFO  
(14:32:09) INFO Removing Value: [HKEY_LOCAL_MACHINE\Software\Microsoft\Windows\CurrentVersion] from Key: [VersionNumber] in games registry 
(14:32:10) INFO Using WINE Registry CLI -- remove
```
The last 5 lines repeat every 5 minutes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Bottles via home-manager
2. Try to create a "gaming" or an "application" bottle

### Additional context
This issue is not present in the Flatpak version. After restarting Bottles, the bottle shows up as damaged. Attempting to repair it will make it show up as a "custom" bottle and also generate 2 more damaged bottles named "dosdevices" and "drive_c".

### Notify maintainers
@bloomvdomino
@psydvl
@SCOTT-HAMILTON

### Metadata

```console
v@leginix ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05pre365028.710fed5a248`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - channels(v): `"home-manager-21.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167179
