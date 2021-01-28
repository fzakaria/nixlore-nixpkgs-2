From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Thu, 28 Jan 2021 01:39:49 +0000
Message-ID: <109094.c768716310@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-768716310
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, this is up to people interested in cross-compilation and not in the scope of this PR.

Hm...

> Right now it is too much of a burden to ask contributors to test cross-compilation like this one if it the majority of dependencies to cross-compile NixOS are not cached by hydra.

I would agree on a simple change, but this is about *introducing a totally new ecosystem* as a basic build dependency to NixOS. This is a design decision with broad repercussions.

Yes it is up to the people interested in cross-compilation, and here I am, stating my concerns.

I agree that it is too much of a burden *right now* to **test** it. I'm not asking that the change works as it is with cross-compilation. I'm asking that, as a distribution, we properly **consider** whether it is causing more breakage than it is worth.

In this instance adding Rust is okay, it looks like it does cross-compile with `pkgsCross`. Sure, `writers` fail, but at the very least the ecosystem is not completely in a bad state. **If** it had been in a bad state like it was during last year (not working), then it would have been a different thing.

I will state it again, in case people only skim my message: **I am not against the change**. I am bringing up **concerns** that **any** decisions to greatly affect the build closure of the base system should keep in mind that cross-compilation should be in a good enough state. It's fine if it doesn't work *at the moment*, things are still in flux, but they have to be in a place where it is known that cross-compilation was working fine recently.

> [...] it is up to people interested in cross-compilation

Repeating this from your message again. What is the solution, if not to raise concerns? Should this get merged-in, then someone interested in cross-compilation comes behind, reverts?
