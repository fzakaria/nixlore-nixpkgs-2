From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc: clarify section on setup hooks
Date: Wed, 28 Apr 2021 09:30:41 +0000
Message-ID: <120998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120998
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to make sense of the documentatation
https://nixos.org/manual/nixpkgs/unstable/#ssec-setup-hooks
after reading this great writeup [What is the `patchShebangs` command in Nix build expressions? ](https://discourse.nixos.org/t/what-is-the-patchshebangs-command-in-nix-build-expressions/12656) I don't fully understand section introduction and the Bintools Wrapper and CC Wrapper sections.

**Expected behavior**
From a reference manual I expect a brief motivation (problem description and solution approach) and then a factual account of how the mechanism works in simple technical terms. Let's take these two paragraphs for example. They are so vague that its almost counterfactual.

> In order to alleviate this burden, the setup hook mechanism was written, where any package can include a shell script that (by convention rather than enforcement by Nix), any downstream reverse-dependency will source as part of its build process. That allows the downstream dependency to merely specify its dependencies, and lets those dependencies effectively initialize themselves. No boilerplate mirroring the list of dependencies is needed.

The first sentence is misleading both in wording as well as semantics: downstream reverse-dependency is probably a tautology, and both terms are vague (although often used in that general context on the web) unless we define them somewhere. Let's say we keep calling packages dependant on a package "reverse-dependencies". They *will* not source `$stdenv/setup`, but they *may*. It's unclear to me what is meant by a "dependency initializing itself" - what is that initialization supposed to do anyway?

Technically the general idea is that given `buildInputs`, a derivation will use `$stdenv/setup` to prepare its build environment by setting `PATH` and compiler flags accordingly. But this is not the dependency doing anything.

> The setup hook mechanism is a bit of a sledgehammer though: a powerful feature with a broad and indiscriminate area of effect. The combination of its power and implicit use may be expedient, but isn’t without costs. Nix itself is unchanged, but the spirit of added dependencies being effect-free is violated even if the letter isn’t.

This is supposed to say to handle it with care, but it's verbose and does not at all explain *why*.

> For example, if a derivation path is mentioned more than once, Nix itself doesn’t care and simply makes sure the dependency derivation is already built just the same—depending is just needing something to exist, and needing is idempotent. However, a dependency specified twice will have its setup hook run twice, and that could easily change the build environment (though a well-written setup hook will therefore strive to be idempotent so this is in fact not observable).

This kind of makes sense to me, but is really dense.

> More broadly, setup hooks are anti-modular in that multiple dependencies, whether the same or different, should not interfere and yet their setup hooks may well do so.

We could put that clearer by saying that setup hooks are in no way isolated from each other other than by careful implementation and use.

**Additional context**
This sounds like a rant, but really this is just a note to myself, because I want to work on this, and a request for more suggestions how to improve the wording. Once I get to it, I will create a PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120998
