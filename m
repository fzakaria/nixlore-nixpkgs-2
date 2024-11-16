From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Replace package without rebuilding world
Date: Sat, 16 Nov 2024 18:23:30 +0000
Message-ID: <132749.c2480714407@nixpkgs.nixlore.dev>
In-Reply-To: <132749@nixpkgs.nixlore.dev>
References: <132749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132749#issuecomment-2480714407
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Guix has a clean way of doing this with grafts (https://guix.gnu.org/blog/2020/grafts-continued/ https://guix.gnu.org/manual/en/html_node/Security-Updates.html).

FWIW, Guix grafts look like a native package manager feature, and would need to be implemented in Nix, not nixpkgs. They seem to be roughly equivalent to `pkgs.replaceDependencies`, applied to the final derivation, but configured on individual packages instead of the top-level. If something like Guix grafts is desired, then that would be probably better filed as a Nix feature request.

> Both of these are not really great options. pkgs.replaceDependencies doesn't work in all cases (I believe I tried replacing qtbase on a package a couple years ago and it either did nothing or broke the package);

I'm willing to bet that, whatever trouble you got with `pkgs.replaceDependencies`, you would also get with grafts, as the underlying mechanism for replacing dependencies is the same (search and replace store paths).

> There have been efforts to implement something similar in Nixpkgs (#10851) but it hasn't been updated in a long time.

I had a look at #10851; though very interesting, it seems to be primarily concerned with a mechanism inside nixpkgs to allow nixpkgs and NixOS to ship security updates to users without requiring rebuilds, and without requiring the user to manually set up something like `system.replaceDependencies` in order to pull them in.

I see a few different related use cases in this space:

1. A nixpkgs user wants to build a derivation, substituting some runtime dependencies with others
2. A NixOS user wants to build their system, globally substituting some runtime dependencies with others
3. nixpkgs maintainers want to ship a version of nixpkgs/NixOS which substitutes some runtime dependencies with others.

1 is solved by [pkgs.replaceDependencies](https://github.com/hsjobeki/nixpkgs/blob/migrate-doc-comments/pkgs/build-support/replace-dependencies.nix#L35:C1). 2 is solved by [system.replaceDependencies.replacements](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=system.replaceDependencies). 3 doesn't seem to have a solution right now, but that's not what this issue is about.

So, yes, I think this particular issue, with the way its initial description is worded, should be closed.
