From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Mon, 15 Nov 2021 21:22:09 +0000
Message-ID: <143820.c969333324@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#issuecomment-969333324
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is impure currently, but i think all user-visible impurity could be resolved by putting a jobserver into nix-daemon directly. reproducibility also shouldn't a problem anymore then, since the only observable difference between builds with vs without an external jobserver would be the result of stat() on jobserver fds.

also we can't quite see how implementing rfc 92 would solve oversubscription. turning make or ninja buildsystems into a lot of computed derivations, one per input file, sounds fine and would be preferrable to this. but what about linkers that can use a jobserver to speed up linking, or build systems like cargo that parallelize internally and externally act on the levels of entire projects?

we'd be delighted about solutions to the problems that don't require hacks like this, but for time being it does seem to us that this is the easiest way to solve oversubscription. we suspect that this is not even be a problem most people have, it'd probably be more useful to speed up hydra (maybe) or for developers building lots of things (where reproducibility is less immediately important, and better efficiency for builds goes a long way). we just don't know, that's why it's a draft :slightly_smiling_face:
