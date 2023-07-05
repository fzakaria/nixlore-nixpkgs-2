From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM fails to boot correctly with additional drives via virtualisation.qemu.drives
Date: Wed, 05 Jul 2023 19:55:58 +0000
Message-ID: <228355.c1622405143@nixpkgs.nixlore.dev>
In-Reply-To: <228355@nixpkgs.nixlore.dev>
References: <228355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228355#issuecomment-1622405143
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't want to have to rebuild those things from scratch every time I boot

With the options I showed, you don't have to rebuild any of those things. The Nix store image is mounted read-only (it has been this way ever since the option `useNixStoreImage` was introduced) and is made writable by layering an overlayfs over it. When `virtualisation.writableStoreUseTmpfs` is false, this writable upper directory that is layered over the read-only Nix store image is a persistent directory on the device that backs `/`. In the normal case this will be the disk configured with `virtualisation.diskImage`.  So with these settings, everything but the original store paths (those determined when you first built the VM) are stored in your persistent VM disk that you keep around for as long as you want. Only the "original" store paths are ever re-assembled into a Nix store image.

But maybe I'm misunderstanding what exactly you want a bit. 

> I don't want to have to rebuild the VM itself and reboot in order to arrange that this development artefacts appear inside the VM

This sounds like you want to share the home directory on your host with the one in your VM via something like 9p.
