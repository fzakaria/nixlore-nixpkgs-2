From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NVIDIA] Missing hardware acceleration libraries (Wayland)?
Date: Mon, 17 Apr 2023 19:52:14 +0000
Message-ID: <224332.c1511992495@nixpkgs.nixlore.dev>
In-Reply-To: <224332@nixpkgs.nixlore.dev>
References: <224332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224332#issuecomment-1511992495
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hardware accelerated OpenGL with VirtIO display driver in QEMU for a Windows VM.

While looking into creating a minimal nixos qemu setup to test this, I ran into the following section on the arch wiki:
> For Windows guests, there is very little information on [VirtIO-gpu OpenGL drivers](https://studiopixl.com/2017-08-27/3d-acceleration-using-virtio.html) but there is [a report that Red Hat abandoned work on it](https://lists.freedesktop.org/archives/virglrenderer-devel/2021-January/001897.html)

Verifying that `nvidia_drv_video.so` is working is actually quite easy since it only exposes the relatively small `libva` API. So if `vainfo` succeeds without errors then that driver is working as intended.
