From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Sun, 28 Nov 2021 14:18:08 +0000
Message-ID: <147596.c981093309@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-981093309
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can check how Qemu was launched, for example: `-vga virtio` and `-device virtio-gpu-pci` will give you a virtio-gpu without OpenGL. To launch with virtio-gpu-gl, you can use `-vga none -device virtio-gpu-gl-pci -display gtk,gl=on`. Inside the VM you can check by running `glinfo` while in a graphical session. It should print `GL_RENDERER: virgl`.
