From: "bramd" <bramd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] brltty: 6.1 -> 6.3; nixos/brltty: use upstream units
Date: Fri, 02 Apr 2021 12:44:17 +0000
Message-ID: <114745.c812514071@nixpkgs.nixlore.dev>
In-Reply-To: <114745@nixpkgs.nixlore.dev>
References: <114745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114745#issuecomment-812514071
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I turned on debug mode for systemd and found that this problem came from this script:

```
[root@nixos:~]# cat /nix/store/bdb1qh3rsbsih5dw4x9mqyizmkb0yb2z-unit-script-brltty_-pre-start/bin/brltty_-pre-start
#!/nix/store/f7jzmxq9bpbxsg69cszx56mw14n115n5-bash-4.4-p23/bin/bash -e
if ! test -f /etc/brlapi.key; then
  /nix/store/7wm2z95f6c1dldpwr51w7kgmnwzb5qs3-brltty-6.3/bin/brltty-genkey -f /etc/brlapi.key
fi
```

It tries to generate a brlapi key in /etc, which is only allowed by root it seems. After generating the key manually:

```
Apr 02 14:38:26 nixos systemd[1]: brltty@-sys-devices-pci0000:00-0000:00:11.0-0000:02:00.0-usb2-2\x2d2-2\x2d2.1.service: About to execute /nix/store/7wm2z95f6c1dldpwr51w7kg
mnwzb5qs3-brltty-6.3/libexec/brltty/systemd-wrapper
Apr 02 14:38:26 nixos systemd[1]: brltty@-sys-devices-pci0000:00-0000:00:11.0-0000:02:00.0-usb2-2\x2d2-2\x2d2.1.service: Forked /nix/store/7wm2z95f6c1dldpwr51w7kgmnwzb5qs3-
brltty-6.3/libexec/brltty/systemd-wrapper as 1197
Apr 02 14:38:26 nixos systemd[1]: brltty@-sys-devices-pci0000:00-0000:00:11.0-0000:02:00.0-usb2-2\x2d2-2\x2d2.1.service: Can't open PID file /run/brltty/brltty--sys-devices
-pci0000:00-0000:00:11.0-0000:02:00.0-usb2-2\x2d2-2\x2d2.1.pid (yet?) after start: Operation not permitted
Apr 02 14:38:26 nixos systemd[1]: brltty@-sys-devices-pci0000:00-0000:00:11.0-0000:02:00.0-usb2-2\x2d2-2\x2d2.1.service: Main process exited, code=exited, status=127/n/a
Apr 02 14:38:26 nixos systemd[1]: brltty@-sys-devices-pci0000:00-0000:00:11.0-0000:02:00.0-usb2-2\x2d2-2\x2d2.1.service: Failed with result 'exit-code'.
```
