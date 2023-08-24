From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: support unlocking in systemd-based stage1
Date: Thu, 24 Aug 2023 00:39:00 +0000
Message-ID: <249556.c1690818705@nixpkgs.nixlore.dev>
In-Reply-To: <249556@nixpkgs.nixlore.dev>
References: <249556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249556#issuecomment-1690818705
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused at how the test fails. Unlike the non-systemd initramfs encrypted bcachefs root test and all the other tests (even with systemd initramfs), waiting for `local-fs.target` doesn't seem to result in `/boot` being mounted. Adding a `wait_for_unit("boot.mount")` or `wait_for_unit("local-fs-pre.target")` fixes it for some reason.
