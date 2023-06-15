From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.hasPrefix`: init
Date: Thu, 15 Jun 2023 16:21:31 +0000
Message-ID: <237610.rc1231262800@nixpkgs.nixlore.dev>
In-Reply-To: <237610.patch.592213ad3f4d@nixpkgs.nixlore.dev>
References: <237610@nixpkgs.nixlore.dev> <237610.patch.592213ad3f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237610#discussion_r1231262800
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +173,54 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +  Whether the second path is a prefix of the first path, or equal to it.
> +  Throws an error if the paths don't share the same filesystem root.
> +
> +  Laws:
> +
> +  - Equivalent to whether some subpath exists that can be appended to the first path to get the second path:
> +
> +        hasPrefix p q <-> exists s . append p s == q

```suggestion
        hasPrefix p q
          =
        ∃s. (append p s == q)
```
A good definition of ∃ is easy to find with a search engine nowadays, whereas `exists` is imaginary syntax that's impossible to find.

I think it's ok to use `=` in meta syntax.
I had to look up that `<->` is `iff`. Maybe I'm dumb, because I did take math courses in uni... Anyway, the search result for `<->` isn't as good as ∃, for what it's worth, but most of all, we don't need this operator.
