From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM failing to start on boot: white screen, "Please contact a system administrator"
Date: Wed, 08 Dec 2021 10:53:48 +0000
Message-ID: <149539.c988706010@nixpkgs.nixlore.dev>
In-Reply-To: <149539@nixpkgs.nixlore.dev>
References: <149539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149539#issuecomment-988706010
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I would still try early KMS per the suggestion in https://bbs.archlinux.org/viewtopic.php?id=262221 (I think the corresponding thing would be boot.initrd.availableKernelModules.)

Per https://github.com/NixOS/nixos-hardware/blob/4c9f07277bd4bc29a051ff2a0ca58c6403e3881a/common/gpu/amd/default.nix#L4 , nixos-hardware (which I use) sets `boot.initrd.kernelModules` correctly.

Per https://github.com/NixOS/nixpkgs/blob/2a512fa1be4516cf4131ec392ec5ac3d84e80dbf/nixos/modules/system/boot/stage-1.nix#L22 , either `boot.initrd.kernelModules` or `boot.initrd.availableKernelModules` is sufficient.

> Also there is this issue, not sure if related #103746

I tried the workaround in https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229 but this did not change the behaviour.

I will try to:
* build a minimal failing machine
* look for potentially breaking commits
* rig a bisect using https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gnome.nix ? I suspect my issue is partly related to my hardware, and thus this wouldn't find it.
