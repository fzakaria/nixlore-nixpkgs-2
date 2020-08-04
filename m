From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Tue, 04 Aug 2020 22:56:25 +0000
Message-ID: <92106.c668865761@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-668865761
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus, sorry, I had not anticipated that leftovers in `/run/transmission` could cause troubles (here systemd's could not run the `ExecStart=` because `/run/transmission/nix` was still belonging to the previous group you used.
I first thought about adding a `systemd.tmpfiles` rule like `R ${rootDir}` or `Z ${rootDir} 2755 root ${cfg.group}`, but I found a way to avoid using `systemd.tmpfiles` completely by using `RuntimeDirectory=` which will take care of cleaning `/run/transmission` without mounting it in the private mount namespace: `InaccessiblePaths = ["-+${rootDir}"]`.
I've also decided to avoid using the `SETGUID` trick altogether by relaxing more `UMask=`, because it does not feel right to have those intermediate files owned by `cfg.group`, I wrongly thought that `systemd-analyze security transmission` would complain about this, but it's not the case.
I've also fixed a bug in setting `boot.kernel.sysctl`: `mkMerge` must be used instead of `//` to merge attributes guarded by `mkIf`.
Thanks for the report!
