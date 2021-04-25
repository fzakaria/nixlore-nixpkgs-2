From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 25 Apr 2021 14:21:02 +0000
Message-ID: <120571.c826332668@nixpkgs.nixlore.dev>
In-Reply-To: <120571@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#issuecomment-826332668
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If we do this, shouldn't we restrict read access to only those paths we want to back up?
> 
> With `cap_dac_read_search` we bypass all permissions checks and are able to read everything. Without it and with only `ReadOnlyPaths` we would still rely on file and directory permissions. So I'm not exactly sure how to accomplish this.

I think the only way to achieve this is [`TemporaryFileSystem`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#TemporaryFileSystem=). But I guess it's a little overkill.
People who want it can use the `confinement` option.

> > But we could just set DynamicUser only if user is not set.
> 
> The logic could be, that if you set `cfg.user` or `cfg.group` we don't set the cap for you, because you clearly want to constrain things manually, but instead set `ReadOnlyPaths` for `cfg.paths`.
> 
> If you didn't set any of that we run as `DynamicUser` and you can read whatever path.

That's what I had in mind.
