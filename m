From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/generic-extlinux-compatible:_implement_ap?= =?utf-8?q?pend_secrets_to_initrd=E2=80=A6?=
Date: Tue, 25 Jul 2023 11:36:45 +0000
Message-ID: <240358.r1545250753@nixpkgs.nixlore.dev>
In-Reply-To: <240358@nixpkgs.nixlore.dev>
References: <240358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240358#pullrequestreview-1545250753
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally a good idea if this works with u-boot it is valuable for people using ssh in initrd etc.
Although since it is _generic_ extlinux compatible, can we really make assumptions about the bootloader? Do some bootloaders _not_ support multiple cpio archives being concatenated together as initrd? I have no idea.
My suggestion is to make supportsInitrdSecrets mkDefault false and then let the user set it in generic-extlinux-compatible.
