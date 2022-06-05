From: "notfed" <notfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireplumber service fails to start (nixos-22.05)
Date: Sun, 05 Jun 2022 23:25:48 +0000
Message-ID: <176484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176484
X-GitHub-Login: notfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I've been using PipeWire+JACK with `media-session-manager` until now. I'd like to switch to `wireplumber`, but the service crashes at startup. The key error in the logs seems to be: `Jun 05 16:07:41 nixos wireplumber[2109]: failed to create directory /var/empty/.local/state/wireplumber: Operation not permitted`.

The result is that : (1) I have no sound, (2) I see no volume control knob in GNOME, (3) I see no devices appear in `helvum` or any other JACK patchbay tools.

Here's (hopefully) all relevant build configuration:

```
environment.systemPackages = with pkgs; [
    helvum pipewire bluez bluez-tools
];
sound.enable = true;
security.rtkit.enable = true;
services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  jack.enable = true;
  pulse.enable = true;
  socketActivation = true;
  wireplumber.enable = true;
  media-session.enable = false;
  systemWide = true;
};
hardware.pulseaudio.enable = false;
```

Here are some logs:

```
$ sudo systemctl status wireplumber
× wireplumber.service - Multimedia Service Session Manager
     Loaded: loaded (/etc/systemd/system/wireplumber.service; enabled; vendor preset: enabled)
    Drop-In: /nix/store/0kcg3vfpd955clxp4rkrwxf5prn7nbg9-system-units/wireplumber.service.d
             └─overrides.conf
     Active: failed (Result: core-dump) since Sun 2022-06-05 16:07:43 PDT; 3min 4s ago
    Process: 2262 ExecStart=/nix/store/krpg7g2jp38py3g8ihyi1cpgps0c2mz8-wireplumber-0.4.10/bin/wireplumber (code=dumped, signal=SEGV)
   Main PID: 2262 (code=dumped, signal=SEGV)
         IP: 0B in, 0B out
        CPU: 24ms

Jun 05 16:07:43 nixos systemd[1]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jun 05 16:07:43 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 05 16:07:43 nixos systemd[1]: wireplumber.service: Scheduled restart job, restart counter is at 5.
Jun 05 16:07:43 nixos systemd[1]: Stopped Multimedia Service Session Manager.
Jun 05 16:07:43 nixos systemd[1]: wireplumber.service: Start request repeated too quickly.
Jun 05 16:07:43 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 05 16:07:43 nixos systemd[1]: Failed to start Multimedia Service Session Manager.
```

```
$ sudo journalctl -u wireplumber
Jun 05 16:07:41 nixos systemd[1]: Started Multimedia Service Session Manager.
Jun 05 16:07:41 nixos wireplumber[2109]: failed to create directory /var/empty/.local/state/wireplumber: Operation not permitted
Jun 05 16:07:41 nixos wireplumber[2109]: Error acquiring session bus address: Cannot autolaunch D-Bus without X11 $DISPLAY
Jun 05 16:07:41 nixos wireplumber[2109]: failed to create directory /var/empty/.local/state/wireplumber: Operation not permitted
Jun 05 16:07:41 nixos systemd[1]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jun 05 16:07:41 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 05 16:07:41 nixos systemd[1]: wireplumber.service: Scheduled restart job, restart counter is at 1.
Jun 05 16:07:41 nixos systemd[1]: Stopped Multimedia Service Session Manager.
Jun 05 16:07:41 nixos systemd[1]: Started Multimedia Service Session Manager.
Jun 05 16:07:41 nixos wireplumber[2207]: failed to create directory /var/empty/.local/state/wireplumber: Operation not permitted
Jun 05 16:07:41 nixos wireplumber[2207]: Error acquiring session bus address: Cannot autolaunch D-Bus without X11 $DISPLAY
Jun 05 16:07:41 nixos wireplumber[2207]: failed to create directory /var/empty/.local/state/wireplumber: Operation not permitted
Jun 05 16:07:41 nixos systemd[1]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jun 05 16:07:41 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 05 16:07:42 nixos systemd[1]: wireplumber.service: Scheduled restart job, restart counter is at 2.
Jun 05 16:07:42 nixos systemd[1]: Stopped Multimedia Service Session Manager.
Jun 05 16:07:42 nixos systemd[1]: Started Multimedia Service Session Manager.
Jun 05 16:07:42 nixos wireplumber[2223]: failed to create directory /var/empty/.local/state/wireplumber: Operation not permitted
Jun 05 16:07:42 nixos wireplumber[2223]: Error acquiring session bus address: Cannot autolaunch D-Bus without X11 $DISPLAY
Jun 05 16:07:42 nixos wireplumber[2223]: failed to create directory /var/empty/.local/state/wireplumber: Operation not permitted
Jun 05 16:07:42 nixos systemd[1]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jun 05 16:07:42 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 05 16:07:42 nixos systemd[1]: wireplumber.service: Scheduled restart job, restart counter is at 3.
Jun 05 16:07:42 nixos systemd[1]: Stopped Multimedia Service Session Manager.
Jun 05 16:07:42 nixos systemd[1]: Started Multimedia Service Session Manager.
Jun 05 16:07:42 nixos wireplumber[2234]: failed to create directory /var/empty/.local/state/wireplumber: Operation not permitted
Jun 05 16:07:42 nixos wireplumber[2234]: Error acquiring session bus address: Cannot autolaunch D-Bus without X11 $DISPLAY
Jun 05 16:07:42 nixos wireplumber[2234]: failed to create directory /var/empty/.local/state/wireplumber: Operation not permitted
Jun 05 16:07:42 nixos systemd[1]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jun 05 16:07:42 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 05 16:07:42 nixos systemd[1]: wireplumber.service: Scheduled restart job, restart counter is at 4.
Jun 05 16:07:42 nixos systemd[1]: Stopped Multimedia Service Session Manager.
Jun 05 16:07:42 nixos systemd[1]: Started Multimedia Service Session Manager.
Jun 05 16:07:42 nixos wireplumber[2262]: failed to create directory /var/empty/.local/state/wireplumber: Operation not permitted
Jun 05 16:07:42 nixos wireplumber[2262]: failed to create directory /var/empty/.local/state/wireplumber: Operation not permitted
Jun 05 16:07:42 nixos wireplumber[2262]: Error acquiring session bus address: Cannot autolaunch D-Bus without X11 $DISPLAY
Jun 05 16:07:43 nixos systemd[1]: wireplumber.service: Main process exited, code=dumped, status=11/SEGV
Jun 05 16:07:43 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 05 16:07:43 nixos systemd[1]: wireplumber.service: Scheduled restart job, restart counter is at 5.
Jun 05 16:07:43 nixos systemd[1]: Stopped Multimedia Service Session Manager.
Jun 05 16:07:43 nixos systemd[1]: wireplumber.service: Start request repeated too quickly.
Jun 05 16:07:43 nixos systemd[1]: wireplumber.service: Failed with result 'core-dump'.
Jun 05 16:07:43 nixos systemd[1]: Failed to start Multimedia Service Session Manager.
lines 120-167/167 (END)
```

It seems others haven't run into this. What could I be doing wrong?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Place the above build configuration in `/etc/configuration.nix`
2. Run `sudo nixos-rebuild switch`
3. Reboot the computer
4. Run the above-written commands to view relevant logs

### Expected behavior
I expect to the `wireplumber` service to start, and to have sound.

### Notify maintainers
@K900 
@Kranzes 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7-zen1, NixOS, 22.05 (Quokka), 22.05.538.d9794b04bff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(jay): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-21.05-21.05, nixos-22.05-22.05"`
 - channels(root): `"nixos-22.05, nixos-22.05-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176484
