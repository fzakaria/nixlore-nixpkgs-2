From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry PI 3: pitft35-resistive device-tree overlay help needed
Date: Wed, 03 Feb 2021 10:11:19 +0000
Message-ID: <111012.c772392923@nixpkgs.nixlore.dev>
In-Reply-To: <111012@nixpkgs.nixlore.dev>
References: <111012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111012#issuecomment-772392923
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, will have a look!
Is there a chance of being able to apply overlays from userspace after boot? (may be faster to play with, and also support more dynamic hw setup without recompilation)
Smth like
```sh
mount -t configfs none /sys/kernel/config
mkdir -p /sys/kernel/config/device-tree/overlays/myoverlay
cat myoverlay.dtbo > /sys/kernel/config/device-tree/overlays/myoverlay/dtbo
```
Not quite sure what controls support for that, I was getting `permission denied` on `mkdir  /sys/kernel/config/device-tree`. Maybe these commands are little bit off/outdated?
