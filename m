From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-assistant: init at 1.8
Date: Wed, 09 Aug 2023 13:16:44 +0000
Message-ID: <245930.rc1288467404@nixpkgs.nixlore.dev>
In-Reply-To: <245930.rc1288326805@nixpkgs.nixlore.dev>
References: <245930@nixpkgs.nixlore.dev> <245930.rc1288326805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245930#discussion_r1288467404
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btrfs-assistant/default.nix b/pkgs/tools/misc/btrfs-assistant/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, pkg-config
> +, qtbase
> +, qtsvg
> +, qttools
> +, snapper
> +, util-linux
> +, wrapQtAppsHook
> +, enableSnapper ? false

I originally left it always enabled, but thought since it was an optional dependency in the actual program it could be optional to bundle the additional software in the derivation. Snapper is used on Btrfs filesystems to take a snapshot at regular intervals of the filesystem to allow reverting any changes to a prior point in history, which also seemed less needed in NixOS... but I suppose I was close minded in thinking of it only being used there instead of regular Linux distros using Nix.
