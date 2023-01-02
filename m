From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Mon, 02 Jan 2023 11:23:48 +0000
Message-ID: <167220.c1368862220@nixpkgs.nixlore.dev>
In-Reply-To: <167220@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#issuecomment-1368862220
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to update on this, the current problem with this package is that [YottaDB relies on SUID helper](https://docs.yottadb.com/AdminOpsGuide/securityph.html#gtmsecshr-exception) that has to be in a path relative to the main binary and with certain permissions. This is checked at runtime and if this helper lacks the expected permissions or is a symlink to security wrapper, or some other attempt to hack around this, YDB won't work properly.

Nix store simply does not have flexibility to host this kind of application. There are two workarounds I can think of:
- having a NixOS specific patch to modify the YDB code to expect the SUID helper in a specific path, but there is a lot of other issues with that -- it operates in its private directory, so only security wrapper is not sufficient.
- having a wrapper script that will use Nix store only as a bootstrap and "install" YDB to a user's private (configurable) dir with all the correct permissions. This is not ideal but has some potential to work. However, normal users cannot set SUID on the helper binary :-(

Is this something that can be achieved with `systemd-tmpfiles.d` syncing the YDB runtime directory away from Nix store and setting the right permissions on everything?

Any other ideas? Who would be the best person to consult on this?

Relevant issues in YDB project, just for reference:
- https://gitlab.com/YottaDB/DB/YDB/-/issues/862
- https://gitlab.com/YottaDB/DB/YDB/-/issues/491#note_895014698

Relevant code:
- https://gitlab.com/YottaDB/DB/YDB/-/blob/r1.36/sr_unix/gtmsecshr.c
- https://gitlab.com/YottaDB/DB/YDB/-/blob/r1.36/sr_unix/gtmsecshr_wrapper.c
