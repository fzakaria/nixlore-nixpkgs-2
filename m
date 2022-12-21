From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Wed, 21 Dec 2022 02:56:31 +0000
Message-ID: <206949.c1360786332@nixpkgs.nixlore.dev>
In-Reply-To: <206949@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#issuecomment-1360786332
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also if we eventually bring more and more applications into nixpkgs that depend on chicken, they would all be pointing to the one canonical set of eggs. Otherwise each application would need to generate its own dependency lock file and I think this causes more trouble than it helps.

I guess this is the core philosophical problem here.  There are examples of both in nixpkgs.  For example there is currently no central package set for (new) dotnet, and there are lots of node2nix generated files.

Perl, python, ocaml, CL are much more centralised, but they all seem to have packages manually added when needed.  

Rust mostly doesn't even bother to do dependencies in nix and just has the `cargoHash` thing.

Perhaps the closest thing to what you're proposing is the emacs packages (elpa, etc).

I think based on what I see with emacs I'd be happy to put the full chicken repo in nixpkgs.
