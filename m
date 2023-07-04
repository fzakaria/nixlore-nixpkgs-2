From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: klipper-firmware not working due to missing board-link directory
Date: Tue, 04 Jul 2023 12:36:12 +0000
Message-ID: <241413.c1620171088@nixpkgs.nixlore.dev>
In-Reply-To: <241413@nixpkgs.nixlore.dev>
References: <241413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241413#issuecomment-1620171088
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for bringing this up, but unfortunately, I don't have that specific board to test it myself.

As far as I can see, there are some issues here:
1. `board-link` missing: Since https://github.com/NixOS/nixpkgs/pull/230252 we only install `klipper.{bin,elf}`. Could you try building the firmware prior to the change, or provide me the `firmware.cfg`, so that I could try as well to see whether the missing files are indeed created.
2. I'm unsure whether flashing it from `klipper` is actually supported. According to the [`generic configfile`](https://github.com/Klipper3d/klipper/blob/a96608add40e316f25f15d9c9d1c1fbd86dbbebe/config/generic-bigtreetech-skr-mini-e3-v3.0.cfg#L5) from `klipper` using `make flash` is not supported (which is all the `klipper-flash-mcu` command actually does). Can you try building and flashing the firmware manually using `make` and `make flash`?

As a workaround, you could for now copy the built `klipper-firmware` manually.
