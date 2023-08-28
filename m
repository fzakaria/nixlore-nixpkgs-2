From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lem
Date: Mon, 28 Aug 2023 21:19:30 +0000
Message-ID: <250777.c1696427476@nixpkgs.nixlore.dev>
In-Reply-To: <250777@nixpkgs.nixlore.dev>
References: <250777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250777#issuecomment-1696427476
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you update your branch with the current changes in upstream? 

Good idea - merged master just now

> Should we separately package all the lem extensions one by one and add them as dependecies for lem or just directly bundle all their dependecies to lem itself?

We could try either way - bundling them to lem would be a test of how multi-system pacakaging works, I don't remember if it's done like this for anything so far.

> What would be the best way to add lisp packages to the lem executable's sbcl from dev shells? 

Maybe appending to CL_SOURCE_REGISTRY would work? Or maybe we would have to start writing FASLs to `$out/share/common-lisp/` or something instead of next to the source files (or maybe I'm thinking about using packages via `nix profile install` and this is unrelated)
