From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: Splice packages to better support cross
Date: Thu, 19 Nov 2020 15:45:48 +0000
Message-ID: <104201.c730462087@nixpkgs.nixlore.dev>
In-Reply-To: <104201@nixpkgs.nixlore.dev>
References: <104201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104201#issuecomment-730462087
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh 

> If we don't have the current legacy, how would the interpreter + package set could look then. Like Haskell? E.g., create the package set directly, instead of via the interpreter.

Do you mean what bigger changes might we do in addition, like making `pythonXY` and `pythonXYPackages` separately rather than having the latter just be an alias of `pythonXY,pkgs`, just as `haskell.compiler.*` and `haskell.packages.*` are built separately?

>  Would that solve any issues? It should make overriding easier I think, because you no longer need to bother with self.

I'm not sure what you mean. I do think the `.override { overrides = ... }` thing is not as easy to use as the overriding the makeScopes alone allow, so perhaps we could get rid of that `callPackage` and change the docs accordingly. But I didn't want to get into these breaking changes on my own.

> The same fix as for PyPy should be done for Graal.

Graal the JVM thing? Shouldn't we do that in a separate PR?

> In other places of Nixpkgs this will also need to be done eventually. Maybe its better having a single attribute that consists of the 6 `pkgs{theirHost}{theirTarget}` sets? That could be constructed already in `stage.nix`.

Yes that sounds reasonable. But I think rather land this and then try a few other `makeScope` invocations and *then* decide what to abstract. Haskell, python, and xorg (the three examples today) are more different than I'd like, so I'd like to firmly establish the pattern first.
