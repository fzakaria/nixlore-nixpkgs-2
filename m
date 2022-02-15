From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packing Request: grcov
Date: Tue, 15 Feb 2022 23:42:57 +0000
Message-ID: <149209.c1040911021@nixpkgs.nixlore.dev>
In-Reply-To: <149209@nixpkgs.nixlore.dev>
References: <149209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149209#issuecomment-1040911021
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres thoughts on merging this into nixpkgs? I did a version bump, and things *seem* to work apart from a few failing tests. Two of the integration ones are weird linking errors (these seem like edge cases for a very specific test case), and the rest is just being unable to find the `grcov` executable since it's not in the expected location of `./target/(release|debug)/grcov`. I don't think these are show-stoppers. It would be helpful (for me at least) to merge this into nixpkgs instead of copying this overlay around, since this mostly seems to work in my limited testing. As for skipping failing tests we can do something akin to the blightmud derivation and have 

```nix
  checkFlags = let
    skipList = [ "some" "failing" "test" "names" ];
    skipFlag = test: "--skip " + test;
  in builtins.concatStringsSep " " (builtins.map skipFlag skipList);
```

If you don't have the time, I'd be happy to edit the expression to explicitly skip the failing tests and bump input version, then open a PR.
