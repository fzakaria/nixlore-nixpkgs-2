From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Thu, 11 Feb 2021 18:43:39 +0000
Message-ID: <112647.c777706461@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-777706461
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for services, we should aim to use `DynamicUser` anyway.
What we *can* check is that the same declarative configuration does not hand out some `uid` multiple times.

But collisions with either current or prior state are not that easy to handle.. and its *not* just about mutable users, you might just as well have some leftover state from an earlier configuration and the same issue can happen (because explicitly specifying a `uid` in your configuration will always be, and have to be, honored by `setup-users-groups`).
**edit**: in pratice the situation is not that bad though, since then you likely just have an "ordinary" user confronted with some leftover state from a service rather than reverse.
