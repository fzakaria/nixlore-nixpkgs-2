From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 14:15:55 +0000
Message-ID: <108262.c753624002@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753624002
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My server is running on hetzner cloud. So I don't think it would be possible to export the VM as a qcow image :(

even though those are also virtualized, I didn't find a quick way in their UI for such an export.

For now, two more things:
* Please check your full store via `nix-store --verify --check-contents`.
* Run `strace -fT php -v` & `strace -fT php -m` and share the results.
* Also, check for interesting things in your `dmesg` and `journald`.
* Probably reboot your server once. I'm beginning to think that something in your fs may be broken.
