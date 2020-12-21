From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] 3-minute delay at boot waiting for wpa_supplicant to restart; may also result in failure to configure the wireless interface
Date: Mon, 21 Dec 2020 20:11:18 +0000
Message-ID: <107341.c749174284@nixpkgs.nixlore.dev>
In-Reply-To: <107341@nixpkgs.nixlore.dev>
References: <107341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107341#issuecomment-749174284
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant bits of the log

```
Dec 21 19:52:17 nixos systemd-udevd[521]: wlan0: Spawned process '/run/current-system/systemd/bin/systemctl restart wpa_supplicant.service' [693] is taking longer than 59s to complete
Dec 21 19:52:17 nixos systemd-udevd[497]: wlan0: Worker [521] processing SEQNUM=2598 is taking a long time
Dec 21 19:53:14 nixos systemd[1]: systemd-udev-settle.service: Main process exited, code=exited, status=1/FAILURE
Dec 21 19:53:14 nixos systemd[1]: systemd-udev-settle.service: Failed with result 'exit-code'.
Dec 21 19:53:14 nixos systemd[1]: Failed to start Wait for udev To Complete Device Initialization.
Dec 21 19:53:14 nixos systemd[1]: Dependency failed for Network Service.
Dec 21 19:53:14 nixos systemd[1]: Dependency failed for Wait for Network to be Configured.
Dec 21 19:53:14 nixos systemd[1]: systemd-networkd-wait-online.service: Job systemd-networkd-wait-online.service/start failed with result 'dependency'.
Dec 21 19:53:14 nixos systemd[1]: Dependency failed for Extra networking commands..

Dec 21 19:53:14 nixos systemd[1]: network-local-commands.service: Job network-local-commands.service/start failed with result 'dependency'.
Dec 21 19:53:14 nixos systemd[1]: systemd-networkd.service: Job systemd-networkd.service/start failed with result 'dependency'.
Dec 21 19:53:14 nixos systemd[1]: systemd-udev-settle.service: Consumed 7.418s CPU time, no IP traffic.

Dec 21 19:53:14 nixos systemd[1]: Starting Wait for udev To Complete Device Initialization...
Dec 21 19:53:14 nixos systemd[1]: Condition check resulted in Update is Completed being skipped.
Dec 21 19:53:14 nixos udevadm[699]: systemd-udev-settle.service is deprecated. Please fix systemd-networkd.service not to pull it in.
Dec 21 19:54:17 nixos systemd-udevd[521]: wlan0: Spawned process '/run/current-system/systemd/bin/systemctl restart wpa_supplicant.service' [693] timed out after 2min 59s, killing
Dec 21 19:54:17 nixos systemd-udevd[497]: wlan0: Worker [521] processing SEQNUM=2598 killed
Dec 21 19:54:17 nixos systemd-udevd[497]: Worker [521] terminated by signal 9 (KILL)
Dec 21 19:54:17 nixos systemd-udevd[497]: wlan0: Worker [521] failed
Dec 21 19:54:17 nixos systemd[1]: Finished Wait for udev To Complete Device Initialization.
```
