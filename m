From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sgdisk crashes with segmentation fault, can't create partition in GNOME Disks
Date: Mon, 13 Mar 2023 15:31:38 +0000
Message-ID: <219775.c1466372369@nixpkgs.nixlore.dev>
In-Reply-To: <219775@nixpkgs.nixlore.dev>
References: <219775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219775#issuecomment-1466372369
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performed bisect on 22.11. cc @yu-re-ka

3ec8d0d5586257ddde2f3c528a1bef6932fd3c6a is the first bad commit
```
commit 3ec8d0d5586257ddde2f3c528a1bef6932fd3c6a
Author: Yureka <yuka@yuka.dev>
Date:   Sun Oct 16 12:19:32 2022 +0200

    gptfdisk: fix runtime problems with popt 1.19

 pkgs/tools/system/gptfdisk/default.nix     |  5 +++++
 pkgs/tools/system/gptfdisk/popt-1-19.patch | 13 +++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/tools/system/gptfdisk/popt-1-19.patch
```
Reverting atop both release-22.11 and master results in `sgdisk --version` no longer segfaulting, however then it has the problem the above commit seems to be trying to solve.
