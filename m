From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.bluetooth.hsphfpd.enable doesn't ever seem to work
Date: Tue, 13 Dec 2022 19:46:44 +0000
Message-ID: <205957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205957
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since a while ago, I always get an error when switching system configurations, as `hsphfpd.service` failed to start:

```warning: the following units failed: hsphfpd.service

× hsphfpd.service - A prototype implementation used for connecting HSP/HFP Bluetooth devices
     Loaded: loaded (/etc/systemd/system/hsphfpd.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Tue 2022-12-13 19:42:24 WET; 372ms ago
   Duration: 212ms
    Process: 133538 ExecStart=/nix/store/jp1di3nf7vc17jl36q04r6hxjj0hccbx-hsphfpd-2020-12-05/bin/hsphfpd.pl (code=exited, status=255/EXCEPTION)
   Main PID: 133538 (code=exited, status=255/EXCEPTION)
         IP: 0B in, 0B out
        CPU: 101ms
Dec 13 19:42:24 tp systemd[1]: Started A prototype implementation used for connecting HSP/HFP Bluetooth devices.
Dec 13 19:42:24 tp hsphfpd.pl[133538]: Creating listening SCO socket
Dec 13 19:42:24 tp hsphfpd.pl[133538]: Listening SCO socket is already open by other application, maybe broken ofono is running?
Dec 13 19:42:24 tp systemd[1]: hsphfpd.service: Main process exited, code=exited, status=255/EXCEPTION
Dec 13 19:42:24 tp systemd[1]: hsphfpd.service: Failed with result 'exit-code'.

```

There is no Ofono running, my audio-related system config is fairly minimal:

```
  environment.systemPackages = [
    pkgs.alsa-utils
  ];
  hardware.bluetooth.hsphfpd.enable = true;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };
  # explicitly disable pulseaudio, as gnome wants to enable that
  hardware.pulseaudio.enable = false;
```

Commenting out the `hardware.bluetooth.hsphfpd.enable = true;` line obviously makes the problem go away, but obviously it would be more desirable if it would work.

I'm not sure how to debug this.

cc @eadwu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205957
