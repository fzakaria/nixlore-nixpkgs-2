From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: expose forAllSystems
Date: Thu, 20 Jan 2022 08:18:51 +0000
Message-ID: <155709.r857900536@nixpkgs.nixlore.dev>
In-Reply-To: <155709@nixpkgs.nixlore.dev>
References: <155709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155709#pullrequestreview-857900536
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Pulling in an arbitrary list of systems like this is not a solution, because

 - on the one hand, Flakes should enumerate only what the author knows will work - ie you have to care about the list of systems
 - on the other hand, because you don't care about the list of systems, it is not a complete solution, as it still does not allow an arbitrary system to be used by the flake's caller.

This is a design flaw that can and should be solved in Nix. In fact the solution will be hampered by the existence of this function, as `nix` will need access to the two "genAttrs" arguments individually: a list of systems for testing/CI and a function from system to standard attrs for `nix run`, `nix develop`, etc. See https://github.com/NixOS/nix/issues/3843

Less-used systems and cross compilation seem to have been ignored so far in Flakes. We should stop going down this path. Flakes are marked as experimental for good reason.

I consider this PR blocked on https://github.com/NixOS/nix/issues/3843
