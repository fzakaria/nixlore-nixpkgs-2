From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: nix-gitignore to CommonMark
Date: Fri, 04 Jun 2021 20:03:06 +0000
Message-ID: <125702.rc645820428@nixpkgs.nixlore.dev>
In-Reply-To: <125702.patch.26ac257e4fec@nixpkgs.nixlore.dev>
References: <125702@nixpkgs.nixlore.dev> <125702.patch.26ac257e4fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125702#discussion_r645820428
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/nix-gitignore.section.md b/doc/functions/nix-gitignore.section.md
> @@ -0,0 +1,49 @@
> [...]
> +These functions are derived from the `Filter` functions by setting the first filter argument to `(_: _: true)`:
> +
> +```nix
> +gitignoreSourcePure = gitignoreFilterSourcePure (_: _: true);
> +gitignoreSource = gitignoreFilterSource (_: _: true);
> +```
> +
> +Those filter functions accept the same arguments the `builtins.filterSource` function would pass to its filters, thus `fn: gitignoreFilterSourcePure fn ""` should be extensionally equivalent to `filterSource`. The file is blacklisted iff it\'s blacklisted by either your filter or the gitignoreFilter.

```suggestion
Those filter functions accept the same arguments the `builtins.filterSource` function would pass to its filters, thus `fn: gitignoreFilterSourcePure fn ""` should be extensionally equivalent to `filterSource`. The file is blacklisted if it\'s blacklisted by either your filter or the gitignoreFilter.
```
