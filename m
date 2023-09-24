From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Soju: various refactors
Date: Sun, 24 Sep 2023 16:59:15 +0000
Message-ID: <256974.c1732620009@nixpkgs.nixlore.dev>
In-Reply-To: <256974@nixpkgs.nixlore.dev>
References: <256974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256974#issuecomment-1732620009
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May I ask why? 

Because we don't need to build targets other than executables that will actually be actually used by the end user. Some packages may include cmds for testing, the notable example is [werf](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/cluster/werf/default.nix#L26) which has [one](https://github.com/werf/werf/tree/main/cmd/buildah-test) one for checking buildah compatibility. We only need to look for and build all possible targets in the check phase so that we can run all possible tests if they exist.

> When soju upstream adds some new command in a future release, we will miss that too.

This assumption goes both ways: what if an executable that will only be useful for development purposes will pop up in the new version? Updating or approving the update is done in good faith by the maintainer, this includes checking the changelog and looking up diffs to prevent this from happening.
