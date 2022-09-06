From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Tue, 06 Sep 2022 18:02:59 +0000
Message-ID: <189851.c1238485284@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1238485284
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, that's it!

```
$ systemd-run --user --pipe env | grep ^PATH
Running as unit: run-u100.service
PATH=/nix/store/fij51i0dx84p8g94fyc3r4dhdjbg8rp4-systemd-249.7/bin/
21:02:05 sutra ~ (master) $ ls /nix/store/fij51i0dx84p8g94fyc3r4dhdjbg8rp4-systemd-249.7/bin/
bootctl      halt         journalctl  machinectl  reboot      shutdown         systemd-ask-password  systemd-cgtop        systemd-detect-virt  systemd-hwdb     systemd-machine-id-setup  systemd-nspawn  systemd-resolve          systemd-stdio-bridge  systemd-tty-ask-password-agent  udevadm
busctl       hostnamectl  localectl   networkctl  resolvconf  systemctl        systemd-cat           systemd-cryptenroll  systemd-dissect      systemd-id128    systemd-mount             systemd-path    systemd-run              systemd-sysext        systemd-umount                  userdbctl
coredumpctl  init         loginctl    poweroff    resolvectl  systemd-analyze  systemd-cgls          systemd-delta        systemd-escape       systemd-inhibit  systemd-notify            systemd-repart  systemd-socket-activate  systemd-tmpfiles      timedatectl
```

Hence two questions:
1. How do I fix it?
2. Why am I apparently the only one affected by this?
