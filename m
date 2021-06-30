From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Wed, 30 Jun 2021 11:16:55 +0000
Message-ID: <126141.c871314614@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-871314614
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bug comes from nixos-install invoking nix-store with a --store path that is not /. I strongly believe that this is a nix bug and not a nixos-install bug.

Yes, definitely a Nix bug. Note that the screenshots show that it's trying to substitute from `cache.nixos.org` (not `local`!) and then gets ENOENT on a path that isn't supposed to exist.
