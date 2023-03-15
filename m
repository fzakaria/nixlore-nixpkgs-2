From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Wed, 15 Mar 2023 20:05:21 +0000
Message-ID: <221361.c1470763383@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#issuecomment-1470763383
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Zooming back out it's actually not clear at all that a relative path would be a better predicate input than a path value. It breaks the following:
> 
> ```nix
> filter (path: type: path != ./src/README.md) ./src
> ```

This doesn't actually work btw, you'd need `toString` (though that also breaks in lazy trees) as mentioned in above message too :)
