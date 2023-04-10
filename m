From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Bloc?= =?utf-8?q?kers?=
Date: Mon, 10 Apr 2023 04:40:08 +0000
Message-ID: <224457.c1501383113@nixpkgs.nixlore.dev>
In-Reply-To: <224457@nixpkgs.nixlore.dev>
References: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457#issuecomment-1501383113
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

***DDE***

Work on adapting `Deepin Desktop Environment` is still in progress，there are currently 3 necessary PRs remaining to be processed：

- https://github.com/NixOS/nixpkgs/pull/225400 
- https://github.com/NixOS/nixpkgs/pull/225534
- https://github.com/NixOS/nixpkgs/pull/215075 
- [TODO] A nixos modules of dde, [basically from this](https://github.com/linuxdeepin/dde-nixos/blob/main/flake.nix)

The DDE component version is consistent with deepin v20 currently，but there are two exceptions：
1. File Manager:
dde-file-manager  requires really heavy patching ([like this](https://github.com/linuxdeepin/dde-nixos/blob/dev/packages/apps/dde-file-manager/default.nix)),  and the v23 version seems to work fine on v20 base

2.  Window Manager:
deepin-kwin in v20 is just to old, can‘t  compile at all.  But embarrassingly, we don't have a tag that can be used normally. In  5.25.0, upstream removed deepin-wm-dbus，which moved to dde-appearance(One of dde-daemon's successors on v23).

Porting DDE v23 is still need months away，It's not stable even on deepin. 

04/25 upd:
- nixos modules for dde, https://github.com/NixOS/nixpkgs/pull/227936
