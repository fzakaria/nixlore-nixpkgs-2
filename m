From: "damhiya" <damhiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suspend does not work
Date: Tue, 24 Jan 2023 11:42:53 +0000
Message-ID: <212415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212415
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can't suspend my system with recent nixos-unstable branch. This is the related kernel log.
```
[  147.167036] sof-audio-pci-intel-tgl 0000:00:1f.3: hda_dsp_set_hw_params_upon_resume: failure in hda_dsp_dais_suspend
[  147.167039] sof-audio-pci-intel-tgl 0000:00:1f.3: error: setting hw_params flag during suspend -22
[  147.167040] sof-audio-pci-intel-tgl 0000:00:1f.3: PM: pci_pm_suspend(): snd_sof_suspend+0x0/0x10 [snd_sof] returns -22
[  147.167051] sof-audio-pci-intel-tgl 0000:00:1f.3: PM: dpm_run_callback(): pci_pm_suspend+0x0/0x160 returns -22
[  147.167054] sof-audio-pci-intel-tgl 0000:00:1f.3: PM: failed to suspend async: error -22
[  147.492087] PM: Some devices failed to suspend, or early wake event detected
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install pipewire with recent nixos-unstable branch (1b1f50645af2a70dc93eae18bfd88d330bfbcf7f)
2. run `systemctl suspend`

### Expected behavior
The system should suspend without error.

### Additional context
There is a related report on pipewire: https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/2960
It seems the problem occurs with pipewire 0.3.64

One possible solution is reverting https://github.com/NixOS/nixpkgs/pull/210351 and wait until the upstream fix the bug. Suspending is critical for laptop.

### Notify maintainers
@jtojnar @kranzes @K900 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.19, NixOS, 23.05 (Stoat), 23.05.20230123.1b1f506`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212415
