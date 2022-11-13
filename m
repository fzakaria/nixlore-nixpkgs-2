From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: enable initrd-udevadm-cleanup-db.service in systemd stage 1
Date: Sun, 13 Nov 2022 08:32:28 +0000
Message-ID: <185116.c1312670998@nixpkgs.nixlore.dev>
In-Reply-To: <185116@nixpkgs.nixlore.dev>
References: <185116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185116#issuecomment-1312670998
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found the fix to the problem: https://git.kernel.org/pub/scm/boot/dracut/dracut.git/tree/modules.d/90dm/11-dm.rules
dracut has been shipping this custom udev rule marking dm devices as `db_persist`, so that they survive the db cleanup.
