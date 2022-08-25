From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Thu, 25 Aug 2022 15:39:02 +0000
Message-ID: <188272.c1227441441@nixpkgs.nixlore.dev>
In-Reply-To: <188272@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#issuecomment-1227441441
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any others? I'm actually curious as I can't think of any. haskell, emacs, vim, node all seem much easier to inspect visually.

Carnix is another one (code generator), so is poetry2nix (reads pyproject.toml).

I think it's disingenuous to say that Emacs is easier to inspect visually, the majority of that lives in massive auto generated files. The same goes for Haskell, Node & many more.

My take is that this whole version in the nix file or not comment is just bike shedding with extremely small practical impact.

> I'm kinda worried about the fact that this is possible. At the moment there is (basically) one way of writing a go package, this seems to allow a lot more variation (and more debates).

Which is intentional. The needs of a packager packaging up an application in a private repo has somewhat different concerns than someone packaging something that is developed entirely outside of the package tree.

`buildGoModule` lacks this flexibility which (imo) makes it unusable as a tool to integrate into a typical development workflow.

`gomod2nix` was designed with both use cases in mind.
