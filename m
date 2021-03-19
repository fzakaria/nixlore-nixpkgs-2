From: "klautcomputing" <klautcomputing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio-modules-bt breaks pulseaudio
Date: Fri, 19 Mar 2021 20:55:51 +0000
Message-ID: <116956.c803126146@nixpkgs.nixlore.dev>
In-Reply-To: <116956@nixpkgs.nixlore.dev>
References: <116956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116956#issuecomment-803126146
X-GitHub-Login: klautcomputing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
systemctl --user status pulseaudio
● pulseaudio.service - Sound Service
     Loaded: loaded (/nix/store/spchay1hsf4zwsxg3246s747080g3lry-pulseaudio-13.0/lib/systemd/user/pulseaudio.service; enabled; vendor >
    Drop-In: /nix/store/i9j1a7sms0vf7r2hg2jl1ya1b9zgng7p-user-units/pulseaudio.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Fri 2021-03-19 14:45:47 MDT; 7min ago
TriggeredBy: ● pulseaudio.socket
    Process: 1399 ExecStart=/nix/store/spchay1hsf4zwsxg3246s747080g3lry-pulseaudio-13.0/bin/pulseaudio --daemonize=no (code=exited, st>
   Main PID: 1399 (code=exited, status=1/FAILURE)
        CPU: 29ms

Mar 19 14:45:47 xray systemd[1284]: pulseaudio.service: Scheduled restart job, restart counter is at 5.
Mar 19 14:45:47 xray systemd[1284]: Stopped Sound Service.
Mar 19 14:45:47 xray systemd[1284]: pulseaudio.service: Start request repeated too quickly.
Mar 19 14:45:47 xray systemd[1284]: pulseaudio.service: Failed with result 'exit-code'.
Mar 19 14:45:47 xray systemd[1284]: Failed to start Sound Service.
```

```
cat /nix/store/i9j1a7sms0vf7r2hg2jl1ya1b9zgng7p-user-units/pulseaudio.service.d/overrides.conf

[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/g6yjvan3vsb0brxc5x66nzm1hzfh4yjq-glibc-locales-2.32-37/lib/locale/locale-archive"
Environment="PATH=/nix/store/w21pgi6691202iafl0cnr7hk6wvvdz3n-coreutils-8.32/bin:/nix/store/70qfzyc5hmvssj7d0dqkqhn827xwgmy3-findutils-4.7.0/bin:/nix/store/3mx947xcmsyk79izqc8ifv31qafp80pc-gnugrep-3.6/bin:/nix/store/n0516fv7vwjbl41nl4q58w9si80ab93i-gnused-4.8/bin:/nix/store/68nknmy289lhldmf4yrrbb3r77d5ba9d-systemd-247.3/bin:/nix/store/w21pgi6691202iafl0cnr7hk6wvvdz3n-coreutils-8.32/sbin:/nix/store/70qfzyc5hmvssj7d0dqkqhn827xwgmy3-findutils-4.7.0/sbin:/nix/store/3mx947xcmsyk79izqc8ifv31qafp80pc-gnugrep-3.6/sbin:/nix/store/n0516fv7vwjbl41nl4q58w9si80ab93i-gnused-4.8/sbin:/nix/store/68nknmy289lhldmf4yrrbb3r77d5ba9d-systemd-247.3/sbin"
Environment="TZDIR=/nix/store/kzywnca37s1hav4cb950v0c6255nimys-tzdata-2020f/share/zoneinfo"



PassEnvironment=DISPLAY
RestartSec=500ms
```

```
cat /nix/store/spchay1hsf4zwsxg3246s747080g3lry-pulseaudio-13.0/lib/systemd/user/pulseaudio.service
[Unit]
Description=Sound Service

# We require pulseaudio.socket to be active before starting the daemon, because
# while it is possible to use the service without the socket, it is not clear
# why it would be desirable.
#
# A user installing pulseaudio and doing `systemctl --user start pulseaudio`
# will not get the socket started, which might be confusing and problematic if
# the server is to be restarted later on, as the client autospawn feature
# might kick in. Also, a start of the socket unit will fail, adding to the
# confusion.
#
# After=pulseaudio.socket is not needed, as it is already implicit in the
# socket-service relationship, see systemd.socket(5).
Requires=pulseaudio.socket
ConditionUser=!root

[Service]
ExecStart=/nix/store/spchay1hsf4zwsxg3246s747080g3lry-pulseaudio-13.0/bin/pulseaudio --daemonize=no
LockPersonality=yes
MemoryDenyWriteExecute=yes
NoNewPrivileges=yes
Restart=on-failure
RestrictNamespaces=yes
SystemCallArchitectures=native
SystemCallFilter=@system-service
# Note that notify will only work if --daemonize=no
Type=notify
UMask=0077

[Install]
Also=pulseaudio.socket
WantedBy=default.target
```
