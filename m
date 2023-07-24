From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange nondeterministic boot failure when `boot.initrd.systemd.enable=true`
Date: Mon, 24 Jul 2023 04:50:34 +0000
Message-ID: <245089.c1647203253@nixpkgs.nixlore.dev>
In-Reply-To: <245089@nixpkgs.nixlore.dev>
References: <245089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245089#issuecomment-1647203253
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're missing the fact that `initrd-switch-root.service` has `Wants=initrd-fs.target`, which means all stage 1 FSes, obviously including `/sysroot`, should be pulled in and not stopped by `isolate`.

> So I wonder if the above file should have contained /sysroot as the mountpoint instead of /?

This is added implicitly by nature of being parsed from the file in the `SYSTEMD_SYSROOT_FSTAB` environment variable.
