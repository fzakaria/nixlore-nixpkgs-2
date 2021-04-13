From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/lists: introduce ifilter0, uniqBy, uniq, and fastUnique
Date: Tue, 13 Apr 2021 05:16:56 +0000
Message-ID: <119286.c818443608@nixpkgs.nixlore.dev>
In-Reply-To: <119286@nixpkgs.nixlore.dev>
References: <119286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119286#issuecomment-818443608
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I considered using `filter`, but given that my clone of Nix has the following `FIXME`:

```cpp
/* Filter a list using a predicate; that is, return a list containing
   every element from the list for which the predicate function
   returns true. */
static void prim_filter(EvalState & state, const Pos & pos, Value * * args, Value & v)
{
    state.forceFunction(*args[0], pos);
    state.forceList(*args[1], pos);

    // FIXME: putting this on the stack is risky.
    Value * vs[args[1]->listSize()];
    unsigned int k = 0;
```

I figured not relying on it would be a better idea for robustly handling *huge* lists, which is where you really want to use `fastUnique`. If you did `filter` over `{value, isDup}` pairs and then `map`, I think you'd get the same amount of list allocations but would avoid computing `uniqLength` separately.
