From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: expose forAllSystems
Date: Thu, 20 Jan 2022 15:08:43 +0000
Message-ID: <155709.c1017604411@nixpkgs.nixlore.dev>
In-Reply-To: <155709@nixpkgs.nixlore.dev>
References: <155709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155709#issuecomment-1017604411
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might work on a function that only adds a package to X system if it's a match in meta.platforms that can go in flake-utils or something.

@edolstra This is a performance hazard unless we can make use of `null` in `defaultPackage` to defer this computation to the very last moment. Otherwise, we'll end up evaluating the package for all `systems` even if we only need one, because they attrset _keys_ of `defaultPackage` will depend on all those packages.

EDIT: The `packages.<system>.<name>` has a similar problem causing not the other systems but the conditional sibling packages to be evaluated more often than necessary.
