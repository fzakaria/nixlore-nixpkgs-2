From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: expose forAllSystems
Date: Thu, 20 Jan 2022 09:55:25 +0000
Message-ID: <155709.c1017300495@nixpkgs.nixlore.dev>
In-Reply-To: <155709@nixpkgs.nixlore.dev>
References: <155709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155709#issuecomment-1017300495
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pulling in an arbitrary list of systems like this is not a solution,

I agree, we should not expose `forAllSystems` because it's unspecified what "all" systems are (and that list can change over time).

> Less-used systems and cross compilation seem to have been ignored so far in Flakes.

A common misunderstanding. Flakes "ignore" cross-compilation because there is nothing in flakes to address with respect to cross-compilation. A flake output attribute can return a cross-compiled package just fine. It's just that there is no standard flake output attribute for cross-compiled packages yet, and the new CLI has no special support for them (but neither did the old CLI).
