From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: rename passwordFile in hashedPasswordFile
Date: Sat, 09 Sep 2023 10:21:51 +0000
Message-ID: <254080.c1712477542@nixpkgs.nixlore.dev>
In-Reply-To: <254080@nixpkgs.nixlore.dev>
References: <254080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254080#issuecomment-1712477542
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I love it, this rename is well overdue. Thanks for doing it!

It _is_ possible to use `mkRenamedOptionModule` within a submodule by placing it in the `imports` of the submodule -- the network-interfaces module does this, for instance:

https://github.com/NixOS/nixpkgs/blob/50468ccfc81b17856873a8b3caaeb0d755bebb9e/nixos/modules/tasks/network-interfaces.nix#L347

That said, the warnings that this raises aren't clear about _which_ instance the old option is used in, so it's not ideal anyway and I think I prefer the approach you've used here.
