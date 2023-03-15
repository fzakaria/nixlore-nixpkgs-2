From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Wed, 15 Mar 2023 19:58:43 +0000
Message-ID: <221361.c1470754993@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#issuecomment-1470754993
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth

The main consideration here is that `builtins.path`'s `filter` (and everything else with the same interface like `lib.cleanSourceWith`) is fundamentally problematic because it's called with string values containing absolute paths:
  - The absolute path changes depending where your project lives, which can then influence a poorly written filter, e.g. `name: type: hasInfix "src" name` includes all files if you cloned the repository to `~/src/theRepo`
    - Lazy trees "fixes" this by just stripping `~/src/theRepo` away, leaving absolute paths (still string values) that are actually relative paths, like `"/README.md"`. But this introduces the new problem of inconsistencies between filtering normal paths and lazy paths
  - Comparing string values to paths always returns false, leading to unexpected results, e.g. `name: type: name == ./default.nix` doesn't actually include `default.nix`
    - And with lazy trees, the normal workaround of using `toString` doesn't work anymore

The function introduced here fixes most of those problems (the last one only partially) by using subpath strings for filtering instead, establishing a cleaner foundation to base source filtering on. The main reason for this is really the lazy trees mess, which is entirely abstracted away with this.

But also note that I don't think this interface needs to be directly exposed to the user in most cases (maybe all?), instead a source combinators API (supporting path expressions) should be useful enough to (almost?) never have to write a custom filter function or subpaths.
