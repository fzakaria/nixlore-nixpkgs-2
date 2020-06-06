From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium is missing pipewire / #enable-webrtc-pipewire-capturer flag
Date: Sat, 06 Jun 2020 08:38:33 +0000
Message-ID: <89528.c640013433@nixpkgs.nixlore.dev>
In-Reply-To: <89528@nixpkgs.nixlore.dev>
References: <89528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89528#issuecomment-640013433
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, even my sddm config I also had to `systemctl --user import-environment`, otherwise pipewire complained about not being able to reach dbus:
```
machine # [   48.071876] pipewire[1344]: [E][000000047.980234][dbus.c:319 impl_get_connection()] Failed to connect to system bus: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
```
Afterwards, it segfaulted, as it wasn't able to find `pipewire-media-session`;
```
machine # [  125.055083] pipewire[3400]: [E][000000124.963161][daemon-config.c:202 pw_daemon_config_run_commands()] could not run command exec: 'pipewire-media-session': No such file or directory
machine # [  125.060703] pipewire[3400]: [E][000000124.966654][main.c:123 main()] failed to run config commands: No such file or directory
machine # [  125.080299] pipewire[3398]: [W][000000124.988479][module-rtkit.c:499 idle_func()] could not make thread realtime: No such file or directory
machine # [  125.089448] systemd[830]: pipewire.service: Succeeded.
machine # [  125.134033] systemd[830]: Started Multimedia Service.
machine # [  125.162899] pipewire[3404]: [W][000000125.070852][connection.c:313 prepare_packet()] old version detected
machine # [  125.166924] pipewire[3404]: [W][000000125.074206][connection.c:313 prepare_packet()] old version detected[  125.299964] show_signal_msg: 5 callbacks suppressed
machine # [  125.299966] pool-/nix/store[3401]: segfault at 75641733 ip 00007f1454b9399a sp 00007f143deaf958 error 4 in libc-2.30.so[7f1454a64000+144000]
machine # [  125.302876] Code: 80 7e 10 00 0f 84 f9 fe ff ff e9 81 0d f5 ff 90 89 f8 31 d2 c5 c5 ef ff 09 f0 25 ff 0f 00 00 3d 80 0f 00 00 0f 8f 56 03 00 00 <c5> fe 6f 0f c5 f5 74 06 c5 fd da c1 c5 fd 74 c7 c5 fd d7 c8 85 c9
machine # 
machine # [  125.176436] pipewire[3406]: [E][000000125.074376][daemon-config.c:202 pw_daemon_config_run_commands()] could not run command exec: 'pipewire-media-session': No such file or directory
machine # [  125.180207] pipewire[3406]: [E][000000125.074402][main.c:123 main()] failed to run config commands: No such file or directory
machine # [  125.209818] pipewire[3404]: [W][000000125.118348][module-rtkit.c:499 idle_func()] could not make thread realtime: No such file or directory
machine # [  125.222833] systemd[1]: Created slice system-systemd\x2dcoredump.slice.
machine # [  125.235957] systemd[1]: Started Process Core Dump (PID 3407/UID 0).
```
I patched `pipewire` to be able to find the path to `pipewire-media-session`, and that error message is gone. Now (apart from not being able to find bluez or rtkit) it /might/ only be some version incompatibilities, not sure:
```
machine # [  445.022968] pipewire[2890]: [W][000000444.931311][connection.c:313 prepare_packet()] old version detected
machine # [  445.033512] pipewire[2890]: [W][000000444.942225][connection.c:313 prepare_packet()] old version detected
```
I'll see if I can get as far with your chromium PR, will merge that then, and also submit the pipewire patch.
