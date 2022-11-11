From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run `nixosTests` on darwin
Date: Fri, 11 Nov 2022 15:47:31 +0000
Message-ID: <193336.c1311865271@nixpkgs.nixlore.dev>
In-Reply-To: <193336@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336#issuecomment-1311865271
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to use `nixosTest` with this branch?

It doesn't have a good reason not to, but the immediate problem is that doesn't let you set anything related to either `pkgs` or `hostPkgs`.

It should probably the logic I've highlighted in my previous comment in one way or another.

In your example, perhaps you might get away with setting `nodes.machine.nixpkgs.pkgs` to a linux one by hand?
Really it should be automated though, like `nixosTests` plural.
