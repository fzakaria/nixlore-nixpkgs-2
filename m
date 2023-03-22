From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Wed, 22 Mar 2023 12:15:07 +0000
Message-ID: <221321.c1479471297@nixpkgs.nixlore.dev>
In-Reply-To: <221321@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#issuecomment-1479471297
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I squash all the commits into one and keep the commit messages, or should I just squash my commits and keep yours separately?

that's more of a guideline for committers than for authors. you can merge your commits all you like (as long as the resulting commit train makes sense). do take the test fix from ours too to make sure the test always passes, but please keep the rest of it intact.

> Now service is working well, but it feels a little bit of magic for me

yeah, `KEYD_SOCKET` only exists in 2.4.2, the development version has replaced it with a compile-time setting. stumbled on that while checking why recompiling with `SOCKET_PATH` set didn't work as expected. as for `char-input`, `man systemd.resource-control` has a short guide on how to get to those. you had already used `r` for that class but it didn't work, so the next guess was that it needs `rw` :)
