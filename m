From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: enable initrd-udevadm-cleanup-db.service in systemd stage 1
Date: Sun, 13 Nov 2022 07:08:53 +0000
Message-ID: <185116.c1312655909@nixpkgs.nixlore.dev>
In-Reply-To: <185116@nixpkgs.nixlore.dev>
References: <185116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185116#issuecomment-1312655909
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite still not knowing how to fix the LUKS issue, I've make a nixos test to reproduce it: https://gist.github.com/NickCao/4fa2f532a3ec71ba9a8ff9e3ef9ef1e4

Looks like the device mapper devices are not missing, just udev deciding that they are not ready for prime time, which should have been fixed at the end of https://github.com/systemd/systemd/issues/12953, which has landed in systemd 251.7, but the issue still persists.
