From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/stage-1: Fix library path in libraries, fix ZFS mount options
Date: Thu, 12 May 2022 14:41:05 +0000
Message-ID: <172707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172707
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZFS filesystems may use the `zfsutil` mount.zfs(8) option which is only handled by util-linux's mount(8), not the BusyBox one.
Both `mount` fail silently and use default options, thus security relevant options such as `noexec` and `nosuid` might be dropped without any error or warning whatsoever.

Use util-linux and add the mount helper in case any filesystem uses this option.

Complete stage 1 init's library path patching which previously did not account for libraries against which only libraries link.
This general fix is required to execute `mount.zfs` in stage 1 init and thus fix ZFS usage.

Do a little clean up in the process of this.

At this point, library handling fixes and cleanup might as well be split out into a standalone pull request.
Adding `zfsutil` merely seemed to be the first use case running into this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172707
base-commit: 429a36f313f28f294fbecd38d48496bb9741cd4a
