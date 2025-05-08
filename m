From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Thu, 08 May 2025 17:53:34 +0000
Message-ID: <250003.c2863834198@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-2863834198
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to add on this that this is an issue with LVM under LUKS. NixOS has no idea that /dev/LVM_VG/Whatever actually depends on some encrypted drive.

+1 for this comment.

I'm using LVM under LUKS on my server and this timeout thing is really bothering me. This renders remote unlocking almost useless as I cannot gurantee to SSH into this machine in 90 seconds after booting. 
I already tried using /dev/mapper/* in the filesystem options but the machine still times out after 90 seconds. If someone can give guidance on how to edit this timeout, I'd really appreciate that.
