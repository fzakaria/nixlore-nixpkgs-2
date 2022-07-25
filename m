From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add programs.smartctl.enable option
Date: Mon, 25 Jul 2022 21:13:09 +0000
Message-ID: <182824.c1194636751@nixpkgs.nixlore.dev>
In-Reply-To: <182824@nixpkgs.nixlore.dev>
References: <182824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182824#issuecomment-1194636751
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Or using the `capabilities` mechanism is also better than suid.
> 
> I'll look into that.

After many attempts I got it working with `capabilities = "cap_dac_override,cap_sys_admin+p"` on a system with an NVMe drive. However, that failed in a scary way on a SATA system:

```
$ /run/wrappers/bin/smartctl -a /dev/sda
smartctl 7.2 2020-12-30 r5155 [x86_64-linux-5.15.50] (local build)
Copyright (C) 2002-20, Bruce Allen, Christian Franke, www.smartmontools.org


Probable ATA device behind a SAT layer
Try an additional '-d ata' or '-d sat' argument.
(successful exit)
```

IOW, with capabilities I managed to cripple smartctl -- it neither got a permission denied nor showed the expected output.

If we continue with capabilities instead of setuid, how do we know we don't break smartctl like that for some hardware? Is it worth it? (I'm leaning towards "not" now.)
