From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: enable initrd-udevadm-cleanup-db.service in systemd stage 1
Date: Thu, 18 Aug 2022 04:48:03 +0000
Message-ID: <185116.c1219034838@nixpkgs.nixlore.dev>
In-Reply-To: <185116@nixpkgs.nixlore.dev>
References: <185116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185116#issuecomment-1219034838
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao Ok, the issue that *I* remember having still persists. I thought that systemd issue was related to it, but I suppose it wasn't if they think that systemd issue is fixed.

Essentially, if you define a LUKS device with `boot.initrd.luks.devices`, but you don't have any stage 1 file systems on it, then enabling this service in stage 1 will cause udev to remove its `SYSTEMD_READY` tag, and it won't get picked up again in stage 2. The result is that the file system being mounted in stage 2 cannot find the device and fails.
