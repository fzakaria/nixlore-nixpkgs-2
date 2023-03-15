From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Wed, 15 Mar 2023 19:15:57 +0000
Message-ID: <221361.r1342194821@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#pullrequestreview-1342194821
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Zooming back out it's actually not clear at all that a relative path would be a better predicate input than a path value. It breaks the following:

```nix
filter (path: type: path != ./src/README.md) ./src
```

and it creates ambiguity about what this means

```nix
filter (path: type: path != "./src/README.md") ./src
```

and it highly complicates the transition from

```nix
filter f ./.
```

to

```nix
filter f (extend ../globals.mk ./.)
```

The amazing benefit of path expressions is that you don't need to think about any evaluation whatsoever to determine which file is referenced.
By using relative path strings you lose this incredibly powerful rule.
