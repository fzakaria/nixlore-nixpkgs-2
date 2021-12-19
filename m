From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: add package tests
Date: Sun, 19 Dec 2021 00:18:52 +0000
Message-ID: <151237.c997304607@nixpkgs.nixlore.dev>
In-Reply-To: <151237@nixpkgs.nixlore.dev>
References: <151237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151237#issuecomment-997304607
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah very good. I remember now. I think this might be a non-trivial problem because idris2 sets the path to use to zsh and we can't really override that without patching the idris2 binary generation.
The alternative would be to insert zsh into the test context for darwin, which is impure; on the other hand, I'm not sure we would want idris2 generated binaries to depend directly on nix-store.
I think I'll include zsh in the test env.
