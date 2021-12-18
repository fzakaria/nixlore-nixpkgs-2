From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-smartctl-exporter: init at unstable-2020-11-14
Date: Sat, 18 Dec 2021 15:00:19 +0000
Message-ID: <147056.c997214350@nixpkgs.nixlore.dev>
In-Reply-To: <147056@nixpkgs.nixlore.dev>
References: <147056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147056#issuecomment-997214350
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `CAP_SYS_ADMIN` and `DeviceAllow` are not enough for this exporter to run. Below is my generated systemd unit.

```
# /etc/systemd/system/prometheus-smartctl-exporter.service
[Unit]
After=network.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/mmhbi0x5by8gih5z0sxbr2i1gm1ps39v-glibc-locales-2.33-56/lib/locale/locale-archive"
Environment="PATH=/nix/store/l6f4z8mmcnnxba8w004xn28y0vr4gdkf-coreutils-9.0/bin:/nix/store/v3lvq9hqshyldc4i6f5jy0zs0k5psbws-findutils-4.8.0/bin:/nix/store/nkwls56wcfwi1r0jnkqkvwx2zk7w3qrz-gnugrep-3.7/bin:/nix/store/vklvyr82ajbz7jm7g8dbkh62k20b0dpr-gnused-4.8/bin:/nix/store/aqwqh3drn9bf6qrs70wiyrxaawh1wcnz-systemd-249.5/bin:/nix/store/l6f4z8mmcnnxba8w004xn28y0vr4gdkf-coreutils-9.0/sbin:/nix/store/v3lvq9hqshyldc4i6f5jy0zs0k5psbws-findutils-4.8.0/sbin:/nix/store/nkwls56wcfwi1r0jnkqkvwx2zk7w3qrz-gnugrep-3.7/sbin:/nix/store/vklvyr82ajbz7jm7g8dbkh62k20b0dpr-gnused-4.8/sbin:/nix/store/aqwqh3drn9bf6qrs70wiyrxaawh1wcnz-systemd-249.5/sbin"
Environment="TZDIR=/nix/store/7wxhajvlpndhmcwrpc73sl959yb7jzbr-tzdata-2021c/share/zoneinfo"



AmbientCapabilities=CAP_SYS_ADMIN
CapabilityBoundingSet=CAP_SYS_ADMIN
DeviceAllow=/dev/nvme0
DevicePolicy=closed
DynamicUser=true
ExecStart=/nix/store/bp4061ma1h2vyz01ssrww0fz3qdb5rgq-smartctl_exporter-unstable-2020-11-14/bin/smartctl_exporter -config /nix/store/2xliikcza7ag842vrcs12rjalk3876l5-smartctl-exporter.yml

Group=smartctl-exporter
LockPersonality=true
MemoryDenyWriteExecute=true
NoNewPrivileges=true
PrivateDevices=false
PrivateTmp=true
ProcSubset=pid
ProtectClock=true
ProtectControlGroups=true
ProtectHome=true
ProtectHostname=true
ProtectKernelLogs=true
ProtectKernelModules=true
ProtectKernelTunables=true
ProtectProc=invisible
ProtectSystem=strict
RemoveIPC=true
Restart=always
RestrictAddressFamilies=AF_INET
RestrictAddressFamilies=AF_INET6
RestrictNamespaces=true
RestrictRealtime=true
RestrictSUIDSGID=true
SupplementaryGroups=disk
SystemCallArchitectures=native
SystemCallFilter=@system-service
SystemCallFilter=~@privileged @resources
UMask=0077
User=root
WorkingDirectory=/tmp
```

With `User=root`, this exporter works correctly.
```
Dez 18 22:34:01 ssg systemd[1]: Started prometheus-smartctl-exporter.service.
Dez 18 22:34:01 ssg smartctl_exporter[2445730]: [Info] Starting on 127.0.0.1:9633/metrics
```

Without `User=root`, it stops working.
```
Dez 18 22:27:41 ssg smartctl_exporter[2435759]: [Info] Starting on 127.0.0.1:9633/metrics
Dez 18 22:27:45 ssg smartctl_exporter[2435759]: [Warning] S.M.A.R.T. output reading error: exit status 2
Dez 18 22:27:45 ssg smartctl_exporter[2435759]: [Warning] The device error log contains records of errors.
Dez 18 22:27:45 ssg smartctl_exporter[2435759]: [Error] Smartctl open device: /dev/nvme0 failed: Permission denied
Dez 18 22:27:45 ssg smartctl_exporter[2435759]: [Error] smartctl returned bad data for device /dev/nvme0
Dez 18 22:28:45 ssg smartctl_exporter[2435759]: [Warning] S.M.A.R.T. output reading error: exit status 2
Dez 18 22:28:45 ssg smartctl_exporter[2435759]: [Warning] The device error log contains records of errors.
Dez 18 22:28:45 ssg smartctl_exporter[2435759]: [Error] Smartctl open device: /dev/nvme0 failed: Permission denied
Dez 18 22:28:45 ssg smartctl_exporter[2435759]: [Error] smartctl returned bad data for device /dev/nvme0
```
