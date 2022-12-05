From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "nixos/lib: add /home to pathsNeededForBoot""
Date: Mon, 05 Dec 2022 15:23:43 +0000
Message-ID: <204290.c1337568919@nixpkgs.nixlore.dev>
In-Reply-To: <204290@nixpkgs.nixlore.dev>
References: <204290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204290#issuecomment-1337568919
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really think we need to be moving logic like this out of `activationScripts` rather than making more accommodations for the flawed design that `activationScripts` run before the system is even partially usable. Like in this case, user home directories should be created by a systemd oneshot service that has `RequiresMountsFor=/home` and `Before=local-fs.target`. Doing it in an activation script means mounting `/home` in initrd, which is completely unnecessary, adds more bulk and boot-time overhead to initrd, and makes it difficult to put `/home` on something more esoteric (e.g. something that requires credentials or other files or services from the root fs or OS).

Now I understand that's a big shift in design, so I'm not saying *this PR* has to be the one to start it. But this is definitely the kind of thing that makes me really activation scripts were kept to much more of a minimum.
