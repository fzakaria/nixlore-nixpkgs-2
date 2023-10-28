From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems.examples: use four component triples for embedded
Date: Sat, 28 Oct 2023 21:46:45 +0000
Message-ID: <247490.c1783927337@nixpkgs.nixlore.dev>
In-Reply-To: <247490@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490#issuecomment-1783927337
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs 

\[I realize we've had a bunch of pleasant conversation and collaboration more recently, but your post about from August still deserves a reply, so here it goes.\]

So the way I see is that the current parser except things which are not normal forms, just as GNU config does. Your PR adds testing, which is fantastic! But it also:

- Makes more normal forms that we do need need for expressive power (they are redundant normal forms)
- Add a *lot* complexity handling various special cases

Neither of this these things I like. I specifically want Nixpkgs to not support everything GNU config supports, but GNU config I believe supports *too many things in a chaotic way*; I don't think they would even disagree with that, but rather admit it is the case but say they have little choice because they are bound by 3 decades of back compat. Our parser is much newer, and I do not believe we bound by such decades of weight, so we should strive to come up with something simple and more elegant.

They way I would like to do that is this PR. I think we can change the configs in `exmples.nix`, I do not think think we've made any progress that they do not change. In fact, *using your tests* we should ensure going forward that the configs in `examples.nix` are always normal forms, so this sort of problem does not occur again.

-------

BTW here is one way to think about prioritizing simplicity. In issues like https://github.com/NixOS/nixpkgs/issues/242336, I've promised @trofi something  "look, stuff might seem crazy right now as we do things in weird ways, but once we've cleaned out all the major tech debt I promise it will be simpler than it was before". But if we just do https://github.com/NixOS/nixpkgs/pull/235230 alone, I am breaking that promise --- because there is no timeline for GNU config to drop its legacy cruft, and because we committing to matching a larger and more chaotic subset of it, we are permanently resigning ourselves to more complexity.

Therefore, to ensure the continued acceptance of your (and hopefully our, once I find the time :)) work overhauling how GCC is packaged and bootstrapped, which I consider *among the most foundational important efforts going on with Nixpkgs* for a variety of reasons (the interaction with the minimal bootstrap among them), I feel compelled to mind the complexity budget elsewhere. Ensuring that we don't dramatically increase the `lib.systems.parser` complexity seems to me like a good way to preserve that budget.

-------

There is one triple in `examples.nix` I am no longer trying to change, however, and that is the MinGW configs. After https://git.savannah.gnu.org/cgit/config.git/commit/?id=28ea239c53a2d5d8800c472bc2452eaa16e37af2 the decision from GNU config is loud and clear, and therefore our MinGW configs in `example.nix` should stay the same, and @amjoseph-nixpkgs commit changing the normal form to *not* be `windows-gnu` is exactly correct. I previously singled it out as the first one https://github.com/NixOS/nixpkgs/pull/235230 I wanted different, now in light of these events I am doing a 180 and saying we definitely should accept it!
