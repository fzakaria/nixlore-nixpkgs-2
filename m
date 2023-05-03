From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkd just stops managing my wlan0 after some generation changes
Date: Wed, 03 May 2023 05:01:09 +0000
Message-ID: <195777.c1532455621@nixpkgs.nixlore.dev>
In-Reply-To: <195777@nixpkgs.nixlore.dev>
References: <195777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195777#issuecomment-1532455621
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
▒▒ deploy: xeep: switch: 100.72.11.62
setup profile
activating the configuration...
setting up /etc...
sops-install-secrets: Imported /etc/ssh/ssh_host_rsa_key as GPG key with fingerprint 5e654f4bb0e3b1114af9eccf4246a55397edb8e9
sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint age1dh0xcxkpaj4taq0hkn6ycqhcgc72f4m2j6ux02c07fsu3639nd2stxltes
reloading user units for cole...
setting up tmpfiles
the following new units were started: sys-devices-pci0000:00-0000:00:1c.2-0000:02:00.0-net-wlan0.device, sys-devices-virtual-net-tailscale0.device, sys-subsystem-net-devices-tailscale0.device, sys-subsystem-net-devices-wlan0.device
```

This is an instance where I could tell it was going to fail, so I ssh'd-in in parallel and ran `sudo systemctl restart systemd-udev-trigger`, and noticed this output.

I feel like I'm seeing this more often recently, so trying to provide any information I can.
