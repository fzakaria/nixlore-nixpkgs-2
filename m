From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot-252 loading initrd renders some systems unbootable with "Error preparing initrd: Bad Buffer Size" (suspected broken EFI implementation)
Date: Mon, 22 May 2023 03:40:19 +0000
Message-ID: <227431.c1556474041@nixpkgs.nixlore.dev>
In-Reply-To: <227431@nixpkgs.nixlore.dev>
References: <227431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227431#issuecomment-1556474041
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug in some firmwares. When an initrd is too big, the file reading APIs provided to the boot loader by the firmware fail in weird ways. The kernel knows to work around this when loading initrds passed on the cmdline by reading the initrd in chunks, but systemd-boot does not implement this workaround when loading large files currently. Until recently, systemd-boot has always passed the initrd to the kernel via the cmdline, but in https://github.com/systemd/systemd/pull/22550 (first released in v253 I believe), they changed it to use `LINUX_INITRD_MEDIA`, which requires systemd-boot to load the file itself.

The fix is https://github.com/systemd/systemd/pull/25948, which has not been merged upstream, although it appears to be approved. If we want to fix this in NixOS, we can include that patch, but again it's not even merged upstream yet, so I don't know if that's considered acceptable.

Another workaround is to revert the behavior indirectly by putting initrd in the `options` line of the entry file instead of in an `initrd` line.
