From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable EFI initrd loader
Date: Sat, 16 Oct 2021 01:53:18 +0000
Message-ID: <140587.c944837239@nixpkgs.nixlore.dev>
In-Reply-To: <140587@nixpkgs.nixlore.dev>
References: <140587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140587#issuecomment-944837239
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering why the default value changed for us.

```
[samuel@ednakrabapple:~]$ zcat /proc/config.gz | grep EFI_GENERIC_STUB_INITRD_CMDLINE_LOADER
CONFIG_EFI_GENERIC_STUB_INITRD_CMDLINE_LOADER=y

[samuel@ednakrabapple:~]$ uname -a
Linux ednakrabapple 5.10.68 #1-NixOS SMP Wed Sep 22 10:28:07 UTC 2021 aarch64 GNU/Linux
```

There are [no recent changes to the Kconfig](https://github.com/torvalds/linux/commits/master/drivers/firmware/efi/Kconfig).

Tracking down why this value changed is desirable as it might be hiding some more subtle undesirable change.
