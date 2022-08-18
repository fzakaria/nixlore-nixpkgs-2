From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: enable initrd-udevadm-cleanup-db.service in systemd stage 1
Date: Thu, 18 Aug 2022 02:03:45 +0000
Message-ID: <185116.c1218908634@nixpkgs.nixlore.dev>
In-Reply-To: <185116@nixpkgs.nixlore.dev>
References: <185116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185116#issuecomment-1218908634
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao have you confirmed this doesn't break LUKS? I believe that's the reason we had to disable that previously; it was causing LUKS devices to disappear between stage 1 and stage 2. In particular, this affects file systems that *aren't* mounted in stage 1, but *are* LUKS devices decrypted in stage 1.
