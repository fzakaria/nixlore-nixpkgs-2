From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Fri, 19 Aug 2022 15:08:54 +0000
Message-ID: <186963.c1220789376@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1220789376
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another idea:
5. bind mount `/sysroot/nix/store` from the real system over `/nix/store` from the initrd in stage 1 before launching the chrooted activation script.

It seems to me the best solution if 4. is not desirable. 

EDIT: actually, just the firmware's closure really need to be bind mounted
EDIT2: and maybe the modules' closure too
