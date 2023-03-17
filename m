From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Fri, 17 Mar 2023 18:32:26 +0000
Message-ID: <221361.c1474247259@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#issuecomment-1474247259
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented one path-based and one subpath-based `union` implementation now, just to try them out:

```
nix-repl> lib.sources.unionPath ./. [ ./lib ./nixos/modules ] 
{ _isLibCleanSourceWith = true; filter = «lambda @ /home/tweagysil/antithesis/nixpkgs/lib/sources.nix:280:16»; name = "source"; origSrc = /home/tweagysil/antithesis/nixpkgs; outPath = "/nix/store/mbwzfy61xix03y7pmwz0rrwjzpg5v6sq-source"; }

nix-repl> lib.sources.unionSubpath ./. [ "lib" "nixos/modules" ]
{ _isLibCleanSourceWith = true; filter = «lambda @ /home/tweagysil/antithesis/nixpkgs/lib/sources.nix:291:16»; name = "source"; origSrc = /home/tweagysil/antithesis/nixpkgs; outPath = "/nix/store/mbwzfy61xix03y7pmwz0rrwjzpg5v6sq-source"; }
```

Notably with such a `unionPath` function, disadvantage 3. from https://github.com/NixOS/nixpkgs/pull/221361#issuecomment-1474176050 is not relevant (since you don't need to really do anything with the paths yourself, but the other two disadvantages still apply.
