From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: run activation inside systemd-run
Date: Mon, 02 Oct 2023 17:33:59 +0000
Message-ID: <258571.c1743457348@nixpkgs.nixlore.dev>
In-Reply-To: <258571@nixpkgs.nixlore.dev>
References: <258571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258571#issuecomment-1743457348
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was more of the impression that the issue here is that @K900 wanted to test is if systemd-run would work inside a chroot environment with NixOS (e.g.: NixOS live), not in any kind of chroot environment (e.g.: a different distro that does not support systemd).

No, I'm not concerned with other distros; running nixos-rebuild on another distro is meaningless. When you chroot to a NixOS file system and run `systemd-run`, it will not work, because there is no systemd running in that chroot. The `systemd-run` command will fail to connect to a system manager and it will fail.
