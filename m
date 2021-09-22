From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [wpa_supplicant] Missing dbus dependency in service file...?
Date: Wed, 22 Sep 2021 11:43:34 +0000
Message-ID: <138900.c924850763@nixpkgs.nixlore.dev>
In-Reply-To: <138900@nixpkgs.nixlore.dev>
References: <138900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138900#issuecomment-924850763
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are all service files for all combinations (`[21.05 & unstable]` x `[empty & wlan0]`): [wpa_supplicant.zip](https://github.com/NixOS/nixpkgs/files/7210285/wpa_supplicant.zip)
file name "empty" means `interfaces = [ ]`, wlan0 means `interfaces = [ "wlan0" ]`.

It seems if we specify the interfaces = [ "wlan0" ], the two extra line will appended:
`After=sys-subsystem-net-devices-wlan0.device` and `Requires=sys-subsystem-net-devices-wlan0.device`

  diff nixos-21.05-empty.service nixos-21.05-wlan0.service
```````diff
1a2
> After=sys-subsystem-net-devices-wlan0.device
3a5
> Requires=sys-subsystem-net-devices-wlan0.device
13c15
< ExecStart=/nix/store/cwniml0kdpghx2dlcjywi9d4lnwrxxlz-unit-script-wpa_supplicant-start/bin/wpa_supplicant-start
---
> ExecStart=/nix/store/4cvg6fkp9a1j1rvpg7y4bh96w77iq5pw-unit-script-wpa_supplicant-start/bin/wpa_supplicant-start
```````

  diff nixos-unstable-empty.service nixos-unstable-wlan0.service
```````diff
1a2
> After=sys-subsystem-net-devices-wlan0.device
3c4,5
< Description=WPA Supplicant instance
---
> Description=WPA Supplicant instance for interface wlan0
> Requires=sys-subsystem-net-devices-wlan0.device
13c15
< ExecStart=/nix/store/0cpyx7x8zh75d8wh043nqvkck05wrx85-unit-script-wpa_supplicant-start/bin/wpa_supplicant-start
---
> ExecStart=/nix/store/siz9fn5mm9ms57pv9wazh94izx48lch8-unit-script-wpa_supplicant-wlan0-start/bin/wpa_supplicant-wlan0-start
```````

Next step I will try there 4 img and feedback `journalctl -u wpa_supplicant` log : )
