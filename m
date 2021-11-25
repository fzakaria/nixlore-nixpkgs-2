From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't launch sway in a vmware virtual machine.
Date: Thu, 25 Nov 2021 21:44:44 +0000
Message-ID: <147392.c979480882@nixpkgs.nixlore.dev>
In-Reply-To: <147392@nixpkgs.nixlore.dev>
References: <147392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147392#issuecomment-979480882
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, KDE Plasma + Wayland is very, very slow (much slower than Xmonad + X), so maybe that's related.

That's likely the issue. Sway doesn't work with all virtualized GPU drivers. Not sure if VMware is even supported. With QEMU it works with `-vga none -device virtio-gpu-pci` (s. NixOS VM test for Sway).

Edit: The Sway log even contains that information:
```
VMware: No 3D enabled (0, Success).
VMware: No 3D enabled (0, Success).
00:00:00.108 [ERROR] [wlr] [render/egl.c:281] Software rendering detected, please use the WLR_RENDERER_ALLOW_SOFTWARE environment variable to proceed
```
