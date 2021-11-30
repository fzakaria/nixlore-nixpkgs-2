From: "coventry" <coventry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VBoxClient --vmsvga fails
Date: Tue, 30 Nov 2021 03:35:33 +0000
Message-ID: <147971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147971
X-GitHub-Login: coventry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install to empty virtualbox VM from [64-bit GNOME ISO](https://channels.nixos.org/nixos-21.05/latest-nixos-gnome-x86_64-linux.iso)
2. Upgrade to `nixos-unstable` and `nixpkgs-unstable`, to get virtualbox guest additions version 6.1.28, per `VBoxClient --version`
3. Install virtualbox 6.1.28 on the ubuntu 20.04 host from the [deb file](https://download.virtualbox.org/virtualbox/6.1.28/virtualbox-6.1_6.1.28-147628~Ubuntu~eoan_amd64.deb), note that that is for the ubuntu eoan release, whereas 20.04 is for focal. I assume they didn't do a focal deb because the eoan worked fine, as far as they could tell.)
4. Restart VM, video resizing doesn't work.
5. Try starting VMSVGA service explicitly:

   ```console
   nixos@nixos:~]$ VBoxClient --verbose --vmsvga -f
   Starting DRM client.
   execve for eturns the following error 1011679680 <NULL>
   sh: line 2: notify-send: command not found
   sh: line 1: xmessage: command not found
   VBoxClient: execve for eturns the following error 1011679680 <NULL>
   Running service failed: VERR_NOT_AVAILABLE
   ```
   The error value, 1011679680, changes from run to run.

### Expected behavior
virtualbox guest additions should start automatically on guest startup, and resize the video to fit the monitors virtualbox presents.

### Additional context

`VBoxClient --verbose --clipboard` starts the clipboard-sharing service correctly.

### Notify maintainers

- @lovesegfault, based on [this PR](https://github.com/NixOS/nixpkgs/pull/143921).
- @svanderburg
- @cdepillabout

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-22.05pre334685.8a308775674, nixpkgs-22.05pre334669.f366af7a1b3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147971
