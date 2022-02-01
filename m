From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharness: use resholvePackage
Date: Tue, 01 Feb 2022 17:00:06 +0000
Message-ID: <157645.c1027064438@nixpkgs.nixlore.dev>
In-Reply-To: <157645@nixpkgs.nixlore.dev>
References: <157645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157645#issuecomment-1027064438
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look at https://github.com/ipfs/go-ipfs/blob/master/test/sharness/t0001-tests-work.sh . IPFS uses an older sharness without the generic extension mechanism. The first thing the test does, is including the `lib/test-lib.sh`. Which holds project-specific test-helpers.

This is what this extension mechanism is meant for. The test-helpers will likely use project-specific binaries and things that make sense in their context, like docker-tools for spawning test containers etc.
We, obviously, cannot know beforehand what those dependencies are going to be and sharness is meant to be referenced from  a project with "SHARNESS_TEST_SRCDIR" set up appropriately.

The `sharnessExtensions` argument lifts test helpers to a package level that works independent of a particular project. So, people can go and write generic sharness-docker-helper functions that other projects can rely on (and that get updated when the docker interface changes).

EDIT:
So, under the assumption that those generic test-helpers are also constructed with `resholvePackage` before included in sharness, this would resolve the whole dependency issue for sharness users.

In conclusion, I am very much in favour of your proposal, but please add a disclaimer next to the `sharnessExtensions` argument that runtime dependencies of its elements are expected to be already resolved.
