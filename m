From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: crash loop on start inside vmware guest
Date: Mon, 04 Oct 2021 19:15:04 +0000
Message-ID: <140513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140513
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I've been running NixOS inside VMware for the past month and recently moved to the unstable branch of nixpkgs to start using the latest Pantheon. Since doing that, I'll sometimes run into a crash loop on booting the VM that will usually fix itself after restarting the VM several times. I believe this issue is a relatively new one and limited to just Pantheon as I haven't run into this behavior when running Gnome on the same unstable branch, nor using Pantheon on the stable channel.

I'm attaching what I believe are relevant logs from `journalctl`. I'm not sure what other info I can provide, but I'm happy to do so.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start up the VM and boot into NixOS
2. Observe the display manager crash and restart three times

### Expected behavior
Pantheon should start without crashing.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
From a look at `journalctl` output:
```
Oct 04 11:49:31 eos systemd[1]: Starting X11 Server...
Oct 04 11:49:31 eos systemd[1]: Started X11 Server.
Oct 04 11:49:31 eos systemd-logind[846]: New session c3 of user lightdm.
Oct 04 11:49:31 eos systemd[1]: Started Session c3 of User lightdm.
Oct 04 11:49:32 eos systemd[1104]: Starting Sound Service...
Oct 04 11:49:32 eos rtkit-daemon[1496]: Successfully made thread 1966 of process 1966 owned by 'lightdm' high priority at nice level -11.
Oct 04 11:49:32 eos rtkit-daemon[1496]: Supervising 1 threads of 1 processes of 1 users.
Oct 04 11:49:32 eos pulseaudio[1966]: Disabling timer-based scheduling because running inside a VM.
Oct 04 11:49:32 eos rtkit-daemon[1496]: Supervising 1 threads of 1 processes of 1 users.
Oct 04 11:49:32 eos rtkit-daemon[1496]: Successfully made thread 1976 of process 1966 owned by 'lightdm' RT at priority 5.
Oct 04 11:49:32 eos rtkit-daemon[1496]: Supervising 2 threads of 1 processes of 1 users.
Oct 04 11:49:32 eos pulseaudio[1966]: ALSA woke us up to write new data to the device, but there was actually nothing to write.
Oct 04 11:49:32 eos pulseaudio[1966]: Most likely this is a bug in the ALSA driver 'snd_ens1371'. Please report this issue to the ALSA developers.
Oct 04 11:49:32 eos pulseaudio[1966]: We were woken up with POLLOUT set -- however a subsequent snd_pcm_avail() returned 0 or another value < min_avail.
Oct 04 11:49:32 eos pulseaudio[1966]: Disabling timer-based scheduling because running inside a VM.
Oct 04 11:49:32 eos rtkit-daemon[1496]: Supervising 2 threads of 1 processes of 1 users.
Oct 04 11:49:32 eos rtkit-daemon[1496]: Successfully made thread 1977 of process 1966 owned by 'lightdm' RT at priority 5.
Oct 04 11:49:32 eos rtkit-daemon[1496]: Supervising 3 threads of 1 processes of 1 users.
Oct 04 11:49:32 eos systemd[1104]: Started Sound Service.
Oct 04 11:49:32 eos bluetoothd[800]: Endpoint registered: sender=:1.64 path=/MediaEndpoint/A2DPSink/sbc
Oct 04 11:49:32 eos bluetoothd[800]: Endpoint registered: sender=:1.64 path=/MediaEndpoint/A2DPSource/sbc
Oct 04 11:49:32 eos kernel: traps: .io.elementary.[1888] general protection fault ip:7f9d00cc54d1 sp:7ffd3cc0b810 error:0 in libgtk-3.so.0.2404.26[7f9d00ab1000+379000]
Oct 04 11:49:32 eos systemd[1]: Started Process Core Dump (PID 1997/UID 0).
Oct 04 11:49:32 eos systemd-coredump[1998]: Process 1888 (.io.elementary.) of user 78 dumped core.
Oct 04 11:49:32 eos systemd[1]: systemd-coredump@2-1997-0.service: Deactivated successfully.
Oct 04 11:49:32 eos systemd-logind[846]: Session c3 logged out. Waiting for processes to exit.
Oct 04 11:49:32 eos bluetoothd[800]: Endpoint unregistered: sender=:1.64 path=/MediaEndpoint/A2DPSink/sbc
Oct 04 11:49:32 eos bluetoothd[800]: Endpoint unregistered: sender=:1.64 path=/MediaEndpoint/A2DPSource/sbc
Oct 04 11:49:33 eos systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
Oct 04 11:49:33 eos systemd[1]: display-manager.service: Failed with result 'exit-code'.
Oct 04 11:49:33 eos systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 3.
Oct 04 11:49:33 eos systemd[1]: Stopped X11 Server.
Oct 04 11:49:33 eos systemd[1]: display-manager.service: Start request repeated too quickly.
Oct 04 11:49:33 eos systemd[1]: display-manager.service: Failed with result 'exit-code'.
Oct 04 11:49:33 eos systemd[1]: Failed to start X11 Server.
Oct 04 11:49:33 eos systemd[1]: display-manager.service: Triggering OnFailure= dependencies.
Oct 04 11:49:33 eos systemd[1]: display-manager.service: Failed to enqueue OnFailure= job, ignoring: Unit plymouth-quit.service not found.
Oct 04 11:49:34 eos systemd[1]: NetworkManager-dispatcher.service: Deactivated successfully.
```
### Notify maintainers
@davidak
@bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.8, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre320334.82155ff501c"`
 - channels(davidlewis): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140513
