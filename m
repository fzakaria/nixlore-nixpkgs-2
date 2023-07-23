From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange nondeterministic boot failure when `boot.initrd.systemd.enable=true`
Date: Sun, 23 Jul 2023 21:41:46 +0000
Message-ID: <245089.c1646966283@nixpkgs.nixlore.dev>
In-Reply-To: <245089@nixpkgs.nixlore.dev>
References: <245089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245089#issuecomment-1646966283
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When the failure happens, it doesn't allow me to log in, as the messages suggest I should. Instead, it says Cannot open access to console, the root account is locked. See sulogin(8) man page for more details. I had never experienced such issues regarding logging in as root.

Currently the root account is not shared by default with systemd stage 1. You can set `boot.initrd.systemd.emergencyAccess` to change this. The valid values are a hashed password, true for unauthenticated access, or false for no access (default false). I personally use `boot.initrd.systemd.emergencyAccess = config.user.users.root.hashedPassword;` but this assumes you're using `hashedPassword` on your regular root account.

Anyway, the problem is clearly that right after `systemd-sysroot-fstab-check` (which is `initrd-parse-etc.service`), everything starts getting unmounted. I don't even see a hint of `initrd-nixos-activation.service` running first, which is a huge red flag. It looks like it's trying to `systemctl isolate` something without the proper dependencies existing. Now, `initrd-parse-etc.service` does have a final effect of starting `initrd-cleanup.service`, which does do `systemctl --no-block isolate initrd-switch-root.target`, but `initrd-cleanup.service` is still ordered `After=initrd.target`, so it should still let everything else happen first, which is not happening here. I do not think it's `initrd-cleanup.service` that's the culprit.

I mean, it's *immediate*. It mounts `/sysroot`, then it immediately (correctly) does `initrd-parse-etc.service` (the `systemd-sysroot-fstab-check` stuff), but then it *immediately* goes to isolate for switch-root, which is very hard to explain.
