From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added dependency to systemd
Date: Sun, 01 Jan 2023 10:14:51 +0000
Message-ID: <199425.r1233409543@nixpkgs.nixlore.dev>
In-Reply-To: <199425@nixpkgs.nixlore.dev>
References: <199425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199425#pullrequestreview-1233409543
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This change looks good so I'm going to merge now, but I'm curious why the chosen route was to make nixos-enter create its own `/tmp`, instead of simply fixing TMPDIR in nixos-install? By that point we've [already created](https://github.com/NixOS/nixpkgs/blob/7e159b1a6745f4d00f77aed23f007e134b0e9fb8/nixos/modules/installer/tools/nixos-install.sh#L138) a temporary directory under the mountpoint, so `TMPDIR=${TMPDIR#"$mountPoint"} nixos-enter ...` should suffice?

Calling `systemd-tmpfiles` in the nixos-enter environment also has the annoying side-effect that it prints a bunch of red warnings like
```
/etc/tmpfiles.d/systemd.conf:23: Failed to replace specifiers in '/run/log/journal/%m': No such file or directory
```
because `/etc/machine-id` does not exist in the mounted root.

EDIT: I see now that creating `/tmp` in nixos-enter is needed for nix-build to work.

Reviewed-by: ncfavier <ncfavier@users.noreply.github.com>
