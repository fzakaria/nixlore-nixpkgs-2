From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add nixos tests with names starting by A or B to all relevant packages
Date: Sun, 04 Apr 2021 00:00:14 +0000
Message-ID: <118442.c812943776@nixpkgs.nixlore.dev>
In-Reply-To: <118442@nixpkgs.nixlore.dev>
References: <118442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118442#issuecomment-812943776
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's definitely true, OTOH AFAICT right now the tooling is using these mostly to inform the user — I'd think that a possibility for false positives would be better than no test at all in such a situation, especially if the nixos test explicitly has the name of the other program to make it clear that we're testing integration between two programs and thus that the problem could stem from the other program :)

That being said, a few of these bother me a bit, like using the borgbackup (little-used program) test for openssh (much-used program)… but OTOH we currently have no passthru.tests for openssh, so having something with possibly some FP if borgbackup is currently broken on master is already better than nothing.

**Especially with tooling that (like nixpkgs-check, and maybe we can backport that to other toolings?) checks whether a breakage is new or was already present on master and errors only upon confirmed regression :)** (emphasis because it's probably the most important part of the message, once we get our tooling to error only on regression and not just on non-build we're good to add as many false positives as we want so long as they're stable)

Over all, my thoughts since introducing it are “passthru.tests should be a hand-picked reasonably fast to build subset of what nixpkgs-review would build, that exerts as much as possible of the API exposed by the package while having as little false positives as possible” — and with that in mind I'm thinking that these additions make sense.

Particularly given that the reciprocal is also true: a breakage in openssh would break the borgbackup test and thus cause false positives there — it's just the way integration testing works.

WDYT?
