From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix make disk image automatic size
Date: Sun, 25 Apr 2021 05:51:38 +0000
Message-ID: <120489.c826262675@nixpkgs.nixlore.dev>
In-Reply-To: <120489@nixpkgs.nixlore.dev>
References: <120489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120489#issuecomment-826262675
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I ran into the same thing. I just happened to be concurrently refactoring make-disk-image.nix to allow for creating swap space after the boot partition and rebased against this PR. Tried `nix-shell -p nix` to get the non-experimental nix and everything worked afterwards.

Anyway, this change looks good to me after spending a Saturday afternoon familiarizing myself with this part of nixpkgs. :+1:

[The swap space changes are in preparation for trying to add ZFS support to it too - my idea is automatically provisioning NixOS images that look [like this](https://grahamc.com/blog/nixos-on-zfs). I have lots of servers where the dataset layout @grahamc  describes works _really_ well, and would love to just build an image that I can dd straight to the disk instead of running a long playbook of commands over and over again for every server with minor differences for every one...]
