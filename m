From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.hasPrefix`: init
Date: Thu, 15 Jun 2023 16:44:54 +0000
Message-ID: <237610.rc1231297803@nixpkgs.nixlore.dev>
In-Reply-To: <237610.rc1231262800@nixpkgs.nixlore.dev>
References: <237610@nixpkgs.nixlore.dev> <237610.rc1231262800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237610#discussion_r1231297803
X-GitHub-Login: infinisil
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

We could also do this to avoid the $\exists$:

> Equivalent to whether some subpath `s` exists that can be appended to the first path to get the second path:
>
>     hasPrefix p q == (append p s == q)

But also, the two `==`'s do look a bit weird, I think something like `<->` would be better, but yeah it's not that well known, I don't mind either way

How about `<=>` or $\iff$?
