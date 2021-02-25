From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reproducible squashfs images: hard links
Date: Thu, 25 Feb 2021 16:10:39 +0000
Message-ID: <114331.c786016848@nixpkgs.nixlore.dev>
In-Reply-To: <114331@nixpkgs.nixlore.dev>
References: <114331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114331#issuecomment-786016848
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

confirmed with `nix-store --dump` and `nix-store --restore` that the NAR format indeed doesn't preserve hard links.

I don't see a way to tell mksquashfs to ignore hard links (`--no-xattrs` doesn't help), so it might be reasonable to avoid having them in /nix/store entirely. I think we should make `nix-build --check` fail on them.

Whether it's better to replace a hard link with a symlink or with a duplicate file depends on the context, I think, so we probably shouldn't have a auto-hook but instead fix this on a per-package basis.
