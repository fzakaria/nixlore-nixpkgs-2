From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Device-Tree-Overlays broke with linux 5.17 due to some dts w/o compatible
Date: Sun, 19 Jun 2022 03:48:53 +0000
Message-ID: <166114.c1159610568@nixpkgs.nixlore.dev>
In-Reply-To: <166114@nixpkgs.nixlore.dev>
References: <166114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166114#issuecomment-1159610568
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I checked the kernel Makefile tooling, and it seems it'll now create `.dtb` files with these overlay applied.

I don't think they are applied at build time. It looks like they are compiled separately to be applied at boot.

One of the problems here is that the kernel is using `.dtb` for compiled overlays, while pretty much everyone else (Raspberry Pi , Beaglebone, RockPi4, Torizon) uses `.dtbo` so they can be distinguished from normal device trees. Perhaps this is something we should ask the kernel to change.

Additionally, the convention of including a `compatible` property in an overlay is only a de facto standard and not documented anywhere I could find. Most overlays follow it, but Beaglebone overlays and these new overlays in the kernel tree do not. Therefore, they cannot be used as is in NixOS.
