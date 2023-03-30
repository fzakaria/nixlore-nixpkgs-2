From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Thu, 30 Mar 2023 22:17:18 +0000
Message-ID: <223932.c1491039497@nixpkgs.nixlore.dev>
In-Reply-To: <223932@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#issuecomment-1491039497
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well that's certainly much simpler :) Though, I'm intrigued by the ordering relationships on `systemd-tmpfiles-setup.service`.
> 
> ```
> DefaultDependencies=no
> After=local-fs.target systemd-sysusers.service systemd-journald.service
> Before=sysinit.target
> ```
> 
> So it will wait for all `fstab` FSes to be mounted, but is still early enough to be before `sysinit.target`. Are these semantics good enough for NixOS? I wonder if there's any services that also have `DefaultDependencies=no` _and_ a user with a home directory that needs creation... I doubt it. A service really shouldn't assume that things like home directories are available before _at least_ `sysinit.target` is reached, if not `basic.target` or even `multi-user.target`.

True. A quick grep also says that no service with `DefaultDependencies = false` and a user with home directories.
