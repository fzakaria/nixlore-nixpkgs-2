From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.kexec: do not use bootloader
Date: Wed, 24 May 2023 23:44:28 +0000
Message-ID: <233035.c1562064116@nixpkgs.nixlore.dev>
In-Reply-To: <233035@nixpkgs.nixlore.dev>
References: <233035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233035#issuecomment-1562064116
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A bootloader test really makes sense to test "default" systemctl kexec behavior which is already broken because systemctl kexec will read the ESP to determine what to kexec by default.
> 
> I thought we determined (while discussing #232660) that this is actually correct, because it means that `systemctl kexec` will boot the same exact things from the ESP that you would boot if you did a real reboot, respecting all the EFI variables that systemd-boot respects like `bootctl set-oneshot`? The only issue is that it doesn't work with near-UKIs like lanzaboote.
> 
> Not relevant for this test as-written though, since it manually loads a kernel/initrd/cmdline before calling `systemctl kexec`. So it's still weird that this test is failing with this change.

Ahem, you're right.

I'm debugging it and this basically boils down to "I don't even know how this test worked" before :P.
When kexecing, the connection to the VM gets cut off, you need to reconnect, on the first time, this is done.

On the second time, this is not. Some garbage appears in the output buffer "Spawning a backdoor shell" which is a not a valid base64 string which is expected by those `succeed/execute` functions. Failing the whole pipeline.

The solution is to properly reconnect and drain the buffer at kexec time to avoid getting those messages for nothing.
