From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-dev (88.0.4300.0): ozone/wayland does not work
Date: Wed, 21 Jul 2021 11:08:22 +0000
Message-ID: <103049.c884104976@nixpkgs.nixlore.dev>
In-Reply-To: <103049@nixpkgs.nixlore.dev>
References: <103049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103049#issuecomment-884104976
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Google Chrome M92+ the Ozone/Wayland support seems to be completely broken on NixOS (coredump during startup):
```
machine: must succeed: su - alice -c 'ulimit -c unlimited; google-chrome-stable --disable-gpu --enable-features=UseOzonePlatform --ozone-platform=wayland file:///nix/store/dys158i1w45akkhq4yjch05gvw3j9kvh-chromium-startup.html & disown'
machine # [   12.016000] su[983]: Successful su for alice by root
machine # [   12.020727] su[983]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   12.039369] su[983]: pam_unix(su:session): session closed for user alice
(0.06 seconds)
machine: waiting for Make Google Chrome the default browser to appear on screen
machine: sending monitor command: screendump /build/tmpvszv49ft/ppm
machine # error: XDG_RUNTIME_DIR not set in the environment.
machine # [985:985:0721/110636.459575:ERROR:wayland_connection.cc(165)] Failed to connect to Wayland display
machine # [985:985:0721/110636.466379:FATAL:ozone_platform_wayland.cc(177)] Failed to initialize Wayland platform
machine # [0721/110636.482198:ERROR:process_memory_range.cc(75)] read out of range
machine # [0721/110636.486048:ERROR:file_io_posix.cc(144)] open /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq: No such file or directory (2)
machine # [0721/110636.487525:ERROR:file_io_posix.cc(144)] open /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq: No such file or directory (2)
machine # [   18.544071] systemd[1]: Created slice system-systemd\x2dcoredump.slice.
machine # [   18.548062] systemd[1]: Started Process Core Dump (PID 1017/UID 0).
machine # [   19.004340] systemd-coredump[1018]: Process 985 (chrome) of user 1000 dumped core.
machine # [   19.036864] systemd[1]: systemd-coredump@0-1017-0.service: Succeeded.
```

```
machine: must succeed: su - alice -c 'ulimit -c unlimited; google-chrome-stable --use-gl=angle --use-angle=swiftshader --enable-features=UseOzonePlatform --ozone-platform=wayland file:///nix/store/dys158i1w45akkhq4yjch05gvw3j9kvh-chromium-startup.html & disown'
machine # [   12.095303] su[983]: Successful su for alice by root
machine # [   12.100314] su[983]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   12.118379] su[983]: pam_unix(su:session): session closed for user alice
(0.06 seconds)
machine: waiting for Make Google Chrome the default browser to appear on screen
machine: sending monitor command: screendump /build/tmprtff_ohl/ppm
machine # error: XDG_RUNTIME_DIR not set in the environment.
machine # [985:985:0721/110454.758153:ERROR:wayland_connection.cc(165)] Failed to connect to Wayland display
machine # [985:985:0721/110454.765594:FATAL:ozone_platform_wayland.cc(177)] Failed to initialize Wayland platform
machine # [0721/110454.774923:ERROR:process_memory_range.cc(75)] read out of range
machine # [0721/110454.777804:ERROR:file_io_posix.cc(144)] open /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq: No such file or directory (2)
machine # [0721/110454.779178:ERROR:file_io_posix.cc(144)] open /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq: No such file or directory (2)
machine # [   18.879406] systemd[1]: Created slice system-systemd\x2dcoredump.slice.
machine # [   18.889760] systemd[1]: Started Process Core Dump (PID 1018/UID 0).
machine # [   19.318813] systemd-coredump[1019]: Process 985 (chrome) of user 1000 dumped core.
machine # [   19.355907] systemd[1]: systemd-coredump@0-1018-0.service: Succeeded.
```

Chromium is still fine though.

I've opened #130921 since there's also a nasty GPU acceleration regression now.
