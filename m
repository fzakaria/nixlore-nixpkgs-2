From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: workaround NixOS/nix#6285
Date: Mon, 21 Mar 2022 10:41:44 +0000
Message-ID: <164644.c1073741098@nixpkgs.nixlore.dev>
In-Reply-To: <164644@nixpkgs.nixlore.dev>
References: <164644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164644#issuecomment-1073741098
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this PR. It now targets `staging-next`, and contains a simple tmpfiles rule addition, instead of patching the Nix package:
```
commit 8b24f7b5914d6b56b76566d340de89de78d42549
Author: Florian Klink <flokli@flokli.de>
Date:   Fri Mar 18 16:22:38 2022 +0100

    nixos/nix-daemon: workaround NixOS/nix#6285
    
    The Nix-provided `nix-daemon.socket` file has a
    
    > ConditionPathIsReadWrite=/nix/var/nix/daemon-socket/socket
    
    line, to skip that unit if /nix/var/nix/daemon-socket/socket is
    read-only (which is the case in some nixos-containers with that folder
    bind-ro-mounted from the host).
    
    In these cases, the unit was skipped.
    
    Systemd 250 (rightfully) started to also skip in these cases:
    
    > [ 237.187747] systemd[1]: Nix Daemon Socket was skipped because of a failed condition check (ConditionPathIsReadWrite=/nix/var/nix/daemon-socket).

    However, systemd < 250 didn't skip if /nix/var/nix/daemon-socket/socket
    didn't /exist at all/, and we were relying on this bug in the case for
    fresh NixOS systems, to have /nix/var/nix/daemon-socket/socket created
    initially.

    Move the creation of that folder to systemd-tmpfiles, by shipping an
    appropriate file in `${nixPackage}/lib/tmpfiles.d/nix-daemon.conf`
    (NixOS/nix#6285).

    In the meantime, set a systemd tmpfiles rule manually in NixOS.

    This has been tested to still work with read-only bind-mounted
    /nix/var/nix/daemon-socket/socket in containers, it'll keep them
    read-only ;-)
```
This is ready for another review.
