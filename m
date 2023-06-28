From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build-vm-with-bootloader` size + hang regression
Date: Wed, 28 Jun 2023 09:48:57 +0000
Message-ID: <240086.c1611106118@nixpkgs.nixlore.dev>
In-Reply-To: <240086@nixpkgs.nixlore.dev>
References: <240086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240086#issuecomment-1611106118
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] and LKL is definitely also a second problem in the whole thing.

At least for ext4 we can use `mkfs.ext4 -d ./root-directory [...]` instead of lkl/cptofs: https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-ext4-fs.nix.

(I guess ideally there would be only one "make disk image/fs" implementation, but apparently we already have multiple ones in `nixos/lib/make-*.nix`.)
