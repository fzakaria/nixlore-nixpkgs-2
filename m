From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown: Protect system from make-initrd-ng
Date: Sun, 01 Jan 2023 20:38:56 +0000
Message-ID: <185085.c1368530564@nixpkgs.nixlore.dev>
In-Reply-To: <185085@nixpkgs.nixlore.dev>
References: <185085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185085#issuecomment-1368530564
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like fedora includes everything necessary for shutdown within initrd. In stage 2, they have `sysinit.target.wants/dracut-shutdown.service`, which starts a [script that unpacks the initrd](https://github.com/dracutdevs/dracut/blob/master/dracut-initramfs-restore.sh) cpio archive into `/run/initramfs`. It's plausible that this is the correct way to do it, since the shutdown process probably needs to mirror the stage 1 process, which some random new NixOS generation the user has switched to may not properly do.
