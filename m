From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Thu, 18 Aug 2022 21:42:37 +0000
Message-ID: <186963.c1219995354@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1219995354
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PaulGrandperrin You can enter a rescue shell in stage 1 by editing the kernel params from the boot loader menu and adding `rd.systemd.unit=rescue.target`. You'll want to have `boot.initrd.systemd.emergencyAccess` set to a hashed password or true for no password.

EDIT: Note that rescue mode does not perform much of the stage 1 boot process. e.g. nixos activation would not have run. You can of course start individual parts of this with the systemctl command.
