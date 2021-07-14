From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable LIRC
Date: Wed, 14 Jul 2021 13:54:13 +0000
Message-ID: <127918.c879913054@nixpkgs.nixlore.dev>
In-Reply-To: <127918@nixpkgs.nixlore.dev>
References: <127918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127918#issuecomment-879913054
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this breaks linux_4_4:

```
GOT: CONFIG_LIRC:
GOT:
GOT: Enable this option to build the Linux Infrared Remote
GOT: Control (LIRC) core device interface driver. The LIRC
GOT: interface passes raw IR to and from userspace, where the
GOT: LIRC daemon handles protocol decoding for IR reception and
GOT: encoding for IR transmitting (aka "blasting").
GOT:
GOT: Symbol: LIRC [=n]
GOT: Type  : tristate
GOT: Prompt: LIRC interface driver
GOT:   Location:
GOT:     -> Device Drivers
GOT:       -> Multimedia support (MEDIA_SUPPORT [=m])
GOT:         -> Remote controller decoders (RC_DECODERS [=y])
GOT:   Defined at drivers/media/rc/Kconfig:15
GOT:   Depends on: MEDIA_SUPPORT [=m] && RC_DECODERS [=y] && RC_CORE [=m]
GOT:
GOT:
GOT:
QUESTION:     LIRC interface driver, NAME: LIRC, ALTS: N/m/?, ANSWER: y
repeated question:     LIRC interface driver at /nix/store/i08cwnb49a77dzcimwxm8lhynvq6qm9r-generate-config.pl line 87.

Error in reading or end of file.
```
