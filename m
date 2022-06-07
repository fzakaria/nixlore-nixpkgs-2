From: "LEv145" <LEv145@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem with rtkit daemon
Date: Tue, 07 Jun 2022 20:48:50 +0000
Message-ID: <176800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176800
X-GitHub-Login: LEv145
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Problem with `rtkit` daemon, which is why a sound does not work in kde5 (plasma)

### Steps To Reproduce
I don't know, I didn't touch any special settings
I recently added a few settings, after which I noticed that there was a problem:
```
boot.kernelModules = ["nf_conntrack_pptp"];
networking.firewall.connectionTrackingModules = [ "pptp" ];
```
But then I removed these settings and rebuild nixos


### Additional context
```py
× rtkit-daemon.service - RealtimeKit Scheduling Policy Service
     Loaded: loaded (/etc/systemd/system/rtkit-daemon.service; linked; vendor preset: enabled)
     Active: failed (Result: exit-code) since Tue 2022-06-07 22:34:29 EET; 6s ago
    Process: 14261 ExecStart=/nix/store/kf5m1bsgi1npscwvk1mbcmmdg2mz9fhp-rtkit-0.13/libexec/rtkit-daemon (code=exited, status=1/FAILURE)
   Main PID: 14261 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 2ms

июн 07 22:34:29 nixos rtkit-daemon[14261]: Successfully dropped privileges.
июн 07 22:34:29 nixos rtkit-daemon[14261]: Successfully limited resources.
июн 07 22:34:29 nixos systemd[1]: rtkit-daemon.service: Main process exited, code=exited, status=1/FAILURE
июн 07 22:34:29 nixos rtkit-daemon[14261]: pthread_create failed: Resource temporarily unavailable
июн 07 22:34:29 nixos rtkit-daemon[14261]: Demoting known real-time threads.
июн 07 22:34:29 nixos systemd[1]: rtkit-daemon.service: Failed with result 'exit-code'.
июн 07 22:34:29 nixos rtkit-daemon[14261]: Demoted 0 threads.
июн 07 22:34:29 nixos systemd[1]: rtkit-daemon.service: Start request repeated too quickly.
июн 07 22:34:29 nixos systemd[1]: rtkit-daemon.service: Failed with result 'exit-code'.
июн 07 22:34:29 nixos systemd[1]: Failed to start RealtimeKit Scheduling Policy Service.
```

### Notify maintainers
This package has no maintainers.

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.379.08950a6e29c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-unstable, nixos-22.05"`
 - channels(lev): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176800
