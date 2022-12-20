From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Tue, 20 Dec 2022 21:28:34 +0000
Message-ID: <206949.c1360295124@nixpkgs.nixlore.dev>
In-Reply-To: <206949@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#issuecomment-1360295124
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback. I did this because I wanted to evaluate chicken in the past and was put off a bit because of the lacking package set in nixpkgs. I got some time to tackle this and maybe this allows me to evaluate the capabilities of chicken again.

It seems like, we are talking about two different use cases here. The fact that, with this change, nixpkgs would track the latest ecosystem state of chicken would allow a small other repository to track this ecosystem via flakes as well. This means that with something like `nix flake update` the project could also update its view of all eggs. Because jumps within nixpkgs can be taken gradually from the external project, if there are too many breaking changes within the dependencies, the project can upgrade the nixpkgs in small increments of, e.g. weeks.

Also if we eventually bring more and more applications into nixpkgs that depend on chicken, they would all be pointing to the one canonical set of eggs. Otherwise each application would need to generate its own dependency lock file and I think this causes more trouble than it helps.

So we have one use-case where we always want to be as up-to-date as possible and one where we want to stick to a certain set of locked eggs. I dont know which one is more common in the chicken ecosystem.

> My concern with this that the ocaml dependency seems rather heavy. Is there a way to do the same thing with chicken itself (or some other lisp)? For me nix path-info -rSh $(nix-build -A ocaml-ng.ocamlPackages_latest.sexp) shows a 1.5G closure.

Keep in mind, that this is only during the generation of the dependency file. If a user of an application wants to simply build a package, this closure would not need to be downloaded. Also if we go down the route to let a bot automatically update this `deps.json` file, then no person would ever need to download this closure for the nixpkgs case. Of course, I can try to bring it down a bit, but this provides a ready to use cli tool to handle sexps. For me it seems to be a well paid price for the ease of maintainability.

> The fact that it had changes in 2021 makes me think there's a possibility that it's still being used, so I'd be hesitant to rip it out.

No problem, we can leave it in.
