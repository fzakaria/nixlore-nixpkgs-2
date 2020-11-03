From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09, regression] LUKS2 password not accepted on boot
Date: Tue, 03 Nov 2020 23:23:45 +0000
Message-ID: <102665.c721426643@nixpkgs.nixlore.dev>
In-Reply-To: <102665@nixpkgs.nixlore.dev>
References: <102665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102665#issuecomment-721426643
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved! I had
```
boot.initrd.luks.devices.enc-pv-disk.allowDiscards = true;
```
in my config.
Maybe related to this:
https://cdn.kernel.org/pub/linux/utils/cryptsetup/v2.3/v2.3.2-ReleaseNotes
> ... this option cannot be used for LUKS2 authenticated encryption (that uses dm-integrity for storing additional per-sector metadata).
At least there was a waning about DISCARD/TRIM not being usable after entering the password, thou I didn't relate this to the issue at first.
