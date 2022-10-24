From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: escape mount options
Date: Mon, 24 Oct 2022 00:23:17 +0000
Message-ID: <197254.c1288245293@nixpkgs.nixlore.dev>
In-Reply-To: <197254@nixpkgs.nixlore.dev>
References: <197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197254#issuecomment-1288245293
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in the commit message, a btrfs subvolume with a space in it could not be mounted before. An example of this would be `subvol=foo bar,noatime,discard=async`.

If you build a NixOS generation with such options set for one of the `fileSystems`, you'd get an invalid fstab. This is simple to test without deploying it in a system: Just `nixos-rebuild build` and take a look at `result/etc/fstab`. Spaces delimit fields in fstab, so if the options have spaces in them, that's invalid. Spaces needs to be substituted with `\040`.

In stage-1 the same problem applied. Additionally, the mount point could also not have a space in it which I also fixed while I was at it.
