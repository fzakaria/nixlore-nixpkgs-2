From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config doesn't "respect" mount options
Date: Tue, 16 Nov 2021 08:48:55 +0000
Message-ID: <146177.c970051237@nixpkgs.nixlore.dev>
In-Reply-To: <146177@nixpkgs.nixlore.dev>
References: <146177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146177#issuecomment-970051237
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In systemd-boot-builder I added `fsyncfs` to flush as fast as possible after new boot entries and kernels are written: https://github.com/NixOS/nixpkgs/blob/6b68d74f036def3d48a23969edfd0fa47f34af3e/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L300

We should potentially do the same for grub - my expectation was that `grub-install` is already doing the flush.
