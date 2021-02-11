From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Thu, 11 Feb 2021 19:04:13 +0000
Message-ID: <112647.c777718476@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-777718476
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in pratice the situation is not that bad though, since then you likely just have an "ordinary" user confronted with some leftover state from a service rather than reverse.

I take that back. There is simply *no way* to detect that collision without accessing the prior state.
The same configuration (`nextcloud` with `uid` allocated by `setup-users-groups` and an ordinary user with declarative and explicit `uid` 1001) will *run perfectly fine* when built on a fresh machine, because `setup-users-groups` will now hand out a different `uid` to `nextcloud` (because it knows that 1001 is in use).
