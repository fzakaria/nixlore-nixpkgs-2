From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: Splice packages to better support cross
Date: Thu, 19 Nov 2020 16:22:42 +0000
Message-ID: <104201.c730485240@nixpkgs.nixlore.dev>
In-Reply-To: <104201@nixpkgs.nixlore.dev>
References: <104201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104201#issuecomment-730485240
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean what bigger changes might we do in addition, like making pythonXY and pythonXYPackages separately rather than having the latter just be an alias of pythonXY,pkgs, just as haskell.compiler.* and haskell.packages.* are built separately?

Yes. The whole overriding is often considered confusing (it is) and different across package sets. If we're making changes that are (potentially) backwards-compatible, we should try to implement what we really want.

> Graal the JVM thing? Shouldn't we do that in a separate PR?

It uses the same `passthru` function. See `pkgs/interpreters/python/default.nix`.

> But I think rather land this and then try a few other makeScope invocations and then decide what to abstract. 

Okay. See also for Qt https://github.com/NixOS/nixpkgs/pull/102168.
