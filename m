From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request:mesa-va-drivers
Date: Sun, 06 Feb 2022 17:53:08 +0000
Message-ID: <157170.c1030881455@nixpkgs.nixlore.dev>
In-Reply-To: <157170@nixpkgs.nixlore.dev>
References: <157170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157170#issuecomment-1030881455
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's close this request then as this is already covered via `mesa.drivers` (and IIRC it should even work out-of-the-box on NixOS - I definitely tested VAAPI with r600 in the past).

https://packages.debian.org/de/sid/amd64/mesa-va-drivers/filelist:
```
/usr/lib/x86_64-linux-gnu/dri/nouveau_drv_video.so
/usr/lib/x86_64-linux-gnu/dri/r600_drv_video.so
/usr/lib/x86_64-linux-gnu/dri/radeonsi_drv_video.so
/usr/share/bug/mesa-va-drivers/control
/usr/share/bug/mesa-va-drivers/script
/usr/share/doc/mesa-va-drivers/changelog.Debian.gz
/usr/share/doc/mesa-va-drivers/changelog.gz
/usr/share/doc/mesa-va-drivers/copyright
```

```console
$ ls -1 $(nix-build --no-out-link -A mesa.drivers)/lib/dri/ | grep _video                                                                                                /var/nixos-channels/unstable
nouveau_drv_video.so
r600_drv_video.so
radeonsi_drv_video.so
```
