From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 08 Aug 2021 22:42:33 +0000
Message-ID: <120571.c894866291@nixpkgs.nixlore.dev>
In-Reply-To: <120571@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#issuecomment-894866291
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we do this, shouldn't we restrict read access to only those paths we want to back up? This is not an improvement for those who already don't run it as root. But we could just set `DynamicUser` only if `user` is not set.

I think we covered this point in that this is an improvement for everyone currently running with root currently. Everyone who sets `user` themselves is out of scope.

> Documented here: freedesktop.org/software/systemd/man/systemd.exec.html#%24EXIT_CODE

Breaking change documented.

> > Another question would be: DynamicUser or fixed user? You probably can't give a DynamicUser write permissions to just about anywhere on the local disk. Is this a usecase where someone should specify explicit user/group? Or should we just allocate the borgbackup user/group?
> 
> What's the use case for local backups anyway? I can only think of a udisks rule that starts a backup when an external drive is plugged in.
> If we want to continue supporting that use case, we should just use the `borg` user that we also use for repos. I wonder why we didn't allocate a static uid for that user.

Previously local backups just worked when relying on the root user. Now you have to specify a specific user to satisfy permissions, because the DynamicUser by itself won't be able to write just anywhere.

I'm not sure if we should fix the default behaviour to restore that functionality, or if we should just document this as a breaking change.

---

I'm sure I lost track of things to do, but the scope is already quite interesting.

Might warrant a small test case.
