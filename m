From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Tue, 12 Jul 2022 09:39:23 +0000
Message-ID: <140792.c1181545918@nixpkgs.nixlore.dev>
In-Reply-To: <140792@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#issuecomment-1181545918
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another possibility is to create an image not for the entire system, but only for the paths that matter for performance.
The `/nix/store` would then be an overlay of a block filesystem on top of 9p. This can reduce the size of the filesystem.
It also removes the need for putting the `testScript` dependencies in an image, solving the recursion problem more elegantly and without eval overhead.

When the filesystem is smaller, it may also be feasible to generate it at the last minute, in the test runner, so that it doesn't have be stored in the store. If the filesystem generation is quick enough, that'd be worthwhile. This can be done with `mkfs.ext4 -d`, which will be faster than `make-disk-image.nix` because it lacks virtualisation overhead and even faster than `make-ext4-fs.nix`.

Instead of `virtualisation.useNixStoreImage = true;` we'd say

    virtualisation.copyStorePaths = [ config.services.gitlab.package ];

------

So our options for improving this are:
 - Optimize 9p directory operations in linux.
 - Add virtiofs to nix-daemon and test driver. This breaks in non-root sandbox, so 9p should also be supported. Deciding at eval time is bad UX. Deciding in the sandbox is impure and probably tricky to generate an fstab for it.
 - Put only part of the system closure in the image.
