From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 10:49:50 +0000
Message-ID: <143820.c2105673998@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#issuecomment-2105673998
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The way that Make does jobserver things seems _really_ fragile in its use of syscall semantics, which is somewhat scary as the prospective implementers of such semantics. I would almost be interested in fixing the client software to use a less fragile and more featureful protocol.

Quick remark though, in the absence of a better protocol that would require adoption across build systems to be useful for the build farm, it seems like to me that having this is a stopgap solution for the current waste at the nixpkgs scale.

There are two type of outcomes:

- excessive instability stemming from the fragile jobserver concept of GNU Make: requires a removal PR
- acceptable operations for that thing: requires an upgrade PR in the future once all build systems move to a better protocol to handle this

It would be interesting to conduct more testing but it would be a shame to pass up on free benefits for the current infrastructure.

Do you think we can realistically get this somewhere first and then open up the work to a better protocol? I think there's also interesting Lix relationships notably with the whole scheduling awareness thingie and learning (can this build benefit from multiple cores, etc, etc.)
