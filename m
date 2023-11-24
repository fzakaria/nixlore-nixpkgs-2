From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Fri, 24 Nov 2023 17:26:23 +0000
Message-ID: <241534.c1825942537@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1825942537
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked at the conversation about device trees, but I do not think that solves my problem since I need the GPIOs driven low very quickly (before the kernel starts) after boot to work around a hardware bug. My understanding of device trees is that they are all kernel-space and will not do anything to the low-level boot firmware (e.g. `/boot/config.txt`), is that correct?

Correct but the `config.txt` and the firmware is still there, it just loads uBoot which loads the device trees (so the fw cannot apply overlays on them and pass that to kernel). Most options of `config.txt` should still work.. I think :upside_down_face:
