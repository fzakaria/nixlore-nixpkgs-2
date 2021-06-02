From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Wed, 02 Jun 2021 12:53:38 +0000
Message-ID: <125354.c853001868@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-853001868
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually not straightforward at all since the overlays distributed by RPi foundation (part of `device-tree_rpi` work with their kernel but we're using the upstream one by default. The most important bit is the `compatible = "brcm,bcm2711";` line, which governs where the overlay is actually applied.

Try the `nixos-hardware` solution and if it doesn't work we can debug further. Also please add which `linuxPackages` you're using.
