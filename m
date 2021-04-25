From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 25 Apr 2021 13:40:04 +0000
Message-ID: <120571.c826326425@nixpkgs.nixlore.dev>
In-Reply-To: <120571@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#issuecomment-826326425
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But we could just set DynamicUser only if user is not set.

The logic could be, that if you set `cfg.user` or `cfg.group` we don't set the cap for you, because you clearly want to constrain things manually, but instead set `ReadOnlyPaths` for `cfg.paths`.

If you didn't set any of that we run as `DynamicUser` and you can read whatever path.
