From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: add deCONZ Zigbee gateway support
Date: Wed, 11 Oct 2023 16:45:24 +0000
Message-ID: <255726.c1758093019@nixpkgs.nixlore.dev>
In-Reply-To: <255726@nixpkgs.nixlore.dev>
References: <255726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255726#issuecomment-1758093019
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picking it out-of-order:

> It's not refactoring though (https://en.wikipedia.org/wiki/Code_refactoring), since the patches introduce externally visible changes. (Actually, that's the only thing they do, so the changes are in fact of a non-refactoring character.)

Let's write it `deconz: improve expression`, then.

> But we could make even bigger reductions by collapsing them all into the PR title nixos: add deCONZ Zigbee gateway support. ('m not suggesting that we do that.)

There are three logical components in this PR:

- The nixpkgs package
- The NixOS module
- The NixOS testing module

This is the typical norm for pull requests, as ratified by the CONTRIBUTING guide.
So there is this explicit lower bound here.

> Is it to minimize the number of commits in a PR?

Yes. The changes listed below are too small to be relevant in isolation.
Further, they do not change the end result of expression (since `meta` is a noop for building):

- deconz: set meta.mainProgram
- deconz: fix meta.platforms
- deconz: set meta.sourceProvenance

These three modifications can be squashed in a single commit, say `deconz: update meta` with a list of added/removed/updated meta attributes.

I concede that `deconz: add NixOS test to passthru.tests` deserves its own commit, since it interacts with another logical  change that spans two files. However this type of change usually goes attached to the NixOS testing module, since without that modification the testing module is unreachable and therefore can't be executed directly by ofborg.

Well, these are the justifications of my rationale.
