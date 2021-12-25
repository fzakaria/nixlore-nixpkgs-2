From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/modules: optimize byName
Date: Sat, 25 Dec 2021 01:09:25 +0000
Message-ID: <152046.c1000954719@nixpkgs.nixlore.dev>
In-Reply-To: <152046@nixpkgs.nixlore.dev>
References: <152046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152046#issuecomment-1000954719
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

values are up because what previously never left foldl' (and thus was never accounted in the eval reports) now makes its way into nix (via the result of map), back into builtins and out again a couple time (for attrNames in zipAttrs, map, catAttrs, concatLists, listToAttrs). the values were always there, they just weren't counted. (**edit**: to clarify this some more. what is now counted as *values* was previously counted as *attrset elements*. every inner mapAttrs result produced *no accounted values*, but each of them *did* produce attrset elements. in fact it produced multiple, we're seeing a 2M reduction in attrset elements for a 600k increase in values here)

specializing and inlining zipAttrsWith doesn't seem worth the code duplication—what might be worth doing though is removing zipAttrsWithNames (only used to define zipAttrsWith) and turning zipAttrsWith into a builtin. we'd still have `map` to contend with as far as value count goes, but it's well worth not doing n² builds on multiple lists of 1000 elements or more.

we've tested this on our full system config, the only notable change in nix-diff was nixos version info. haven't run any tests though.
