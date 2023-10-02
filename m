From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Mon, 02 Oct 2023 18:15:57 +0000
Message-ID: <258571.c1743512740@nixpkgs.nixlore.dev>
In-Reply-To: <258571@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#issuecomment-1743512740
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I'm not concerned with other distros; running nixos-rebuild on another distro is meaningless. When you chroot to a NixOS file system and run `systemd-run`, it will not work, because there is no systemd running in that chroot. The `systemd-run` command will fail to connect to a system manager and it will fail.

Just tested and it really is not working inside the Live NixOS environment. I added a check testing `systemd-run` first and if it fails it will fallback to run it without `systemd-run`.
