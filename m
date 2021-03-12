From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] brltty: 6.1 -> 6.3; nixos/brltty: use upstream units
Date: Fri, 12 Mar 2021 14:50:59 +0000
Message-ID: <114745.c797537693@nixpkgs.nixlore.dev>
In-Reply-To: <114745@nixpkgs.nixlore.dev>
References: <114745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114745#issuecomment-797537693
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bramd Hi, I'm glad you're still using NixOS, even if not much. I would be really stuck without you, thank you.

Uhm, it's possible the units templates don't play well with NixOS. Normally they are broken because they can't be installed declaratively, but here they are being started by udev, so I thought it could still work. Or maybe I missed some file that had to be installed manually.

The starting process is actually pretty involved, it should work like this:
1. an udev rule should fire when the display is detected (I have no idea what its name might be, let's call it `/dev/ttyS0`)
2. systemd should react by creating and starting the `dev-ttyS0.device` and `brltty-device@dev-ttyS0.service` units
3. systemd will then start `brltty@dev-ttyS0.service`, which is the actual service (because it's required by `brltty-device@dev-ttyS0.service`)


So, first I would try to confirm that the udev rule worked: you should check if your device is listed in the output of 
```
systemctl list-units --type device
```
Then, `systemctl status` should show if any units failed to start. A journal log of each of the `brltty-*` unit would help.
Lastly, the `brltty@.service` unit is asking for these paths to exist before starting:
```
/run/brltty
/var/lib/brltty
/var/lib/BrlAPI
```
can you check if they are created?
