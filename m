From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Sat, 29 Oct 2022 11:11:13 +0000
Message-ID: <197547.c1295805298@nixpkgs.nixlore.dev>
In-Reply-To: <197547@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#issuecomment-1295805298
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is conveniently low overhead when it comes to most evalModules calls (submodules), but I have not made a measurement.

What overhead do you mean? Syntactically, `{ specialArgs.class = ... }` seems basically equivalent overhead to `{ class = ... }`. In terms of runtime, either we allocate an extra attr on the top-level arg to `evalModules` or we evaluate an extra attr on `specialArgs`. What's the difference?

> That is exactly the intent. Some things shouldn't be left to opinion.

We shouldn't layer flake-specific knowledge into the module system.

> that choice is a small loss for users and a small win for the ivory tower

I understand your disagreement with my stance, but I object to this characterization. The abstract principles I'm applying here, of composable interfaces without layering violations, are principles I hold *because* I think they result in better software and I'm applying them *because* I think this case is within the context that those principles are sound. The "ivory tower" comment suggests that there is some necessary conflict between theory and practice and I'm choosing theory here, but there is no such conflict.

In this particular case, I only think this is a "loss for users" in a short term sense. The ultimate cost of this decision, and more importantly making decisions like this down the road, is that the code becomes less maintainable, more tightly coupled, more brittle, less usable in new contexts. Especially since the exact same functionality can be moved to components that are actually flake-specific, I see no reason to add this here that wouldn't also result in more and more cruft over time.
