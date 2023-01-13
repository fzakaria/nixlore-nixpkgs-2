From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] netdata: 1.36.1 -> 1.37.1
Date: Fri, 13 Jan 2023 14:50:13 +0000
Message-ID: <207270.c1381971905@nixpkgs.nixlore.dev>
In-Reply-To: <207270@nixpkgs.nixlore.dev>
References: <207270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207270#issuecomment-1381971905
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the situation is that strictly speaking, we cannot merge as-is because for a subset of users this will cause netdata to crash on startup. Presumably. It's also possible that it will just work but with the default configuration.

This subset of users needs to have changed the netdata configuration so it specifically configures the already-deprecated postgres monitor.

Doing this with the current netdata module is very hard.

It is my suspicion that we have exactly 0 users that are in this subset. If we do have some users in this subset, they should have ample skill to switch to the new monitor instead.

Conversely, we'd need to have netdata-137 and _all_ our users will have to start using that instead or suffer security issues. Then, when they upgrade to 23.05, they will have to switch back again.

And, again, we don't know that this change crashes the wrong setup, it might just silently ignore it and use the default settings instead.

So, I'd like to propose that we just merge as-is, to attain maximum benefit for the most users.
