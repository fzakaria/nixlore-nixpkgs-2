From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu-ovmf: broken symlink for `OVMF_*.fd` on `aarch64-linux`
Date: Sat, 02 Sep 2023 19:00:13 +0000
Message-ID: <252927.c1703913454@nixpkgs.nixlore.dev>
In-Reply-To: <252927@nixpkgs.nixlore.dev>
References: <252927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252927#issuecomment-1703913454
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried using `/run/libvirt/nix-ovmf/AAVMF_CODE.fd` ? Those, as you've discovered, are what we build on aarch64 and what you should be using. https://github.com/NixOS/nixpkgs/blob/fd9959156f79e73be5847e2b4ca363c41124ca4c/pkgs/applications/virtualization/OVMF/default.nix#L28-L32

Ideally the libvirt module would either only symlink the platform specific files, or create a common symlink target that would account for the specific platform it is running on. I'm not sure why it is the way it is, but should be handled in the module if it's not working correctly.

https://github.com/NixOS/nixpkgs/blob/fd9959156f79e73be5847e2b4ca363c41124ca4c/nixos/modules/virtualisation/libvirtd.nix#L397-L400
