From: "andOrlando" <andOrlando@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: Init module Waydroid
Date: Thu, 02 Dec 2021 19:39:03 +0000
Message-ID: <141076.c984942616@nixpkgs.nixlore.dev>
In-Reply-To: <141076@nixpkgs.nixlore.dev>
References: <141076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141076#issuecomment-984942616
X-GitHub-Login: andOrlando
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm having some pretty indecipherable issues. I have binder and ashmem, I've run waydroid init and I'm using sway, but when I run `waydroid --details-to-stdout -v session start` I just get this and literally nothing else.

```
(008822) [19:05:11] Save session config: /var/lib/waydroid/session.cfg
(008822) [19:05:11] UserMonitor service is not even started
(008822) [19:05:11] Clipboard service is not even started
```

and when I hit ctrl-c it just repeats itself
```
^C(008822) [19:05:37] UserMonitor service is not even started
(008822) [19:05:37] Clipboard service is not even started
```

running `sudo waydroid --details-to-stdout container start` prints
```
(020744) [19:35:39] % chmod 666 -R /dev/binder
(020744) [19:35:39] % chmod 666 -R /dev/vndbinder
(020744) [19:35:39] % chmod 666 -R /dev/hwbinder
(020744) [19:35:39] Container manager is waiting for session to load
``` 
and then it proceeds to wait forever for `/var/lib/waydroid/session.cfg` to exist, which it does not. (when terminating this, it tells me that lib/python3.9/site-packages/tools/actions/container_manager.py stops on line 113, which is just a time.sleep(1) where it checks for the existance of /var/lib/waydroid/session.cfg)

There are no log outputs on dmesg either

What could this possibly be? it's really not giving me much.
