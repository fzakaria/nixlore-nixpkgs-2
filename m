From: "acolinisi" <acolinisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Sun, 17 Jan 2021 05:42:17 +0000
Message-ID: <93327.c761738398@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-761738398
X-GitHub-Login: acolinisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, currently the answer to these threads is essentially: obtain a recipe for whatever version you need (by scouring the VCS history of Nixpkgs repo (yuck!), finding the recipe in some other recipe store / channel, or by writing the recipe yourself), then add the recipe to the recipe store (e.g. fork+edit Nixpkgs repo, or point into some other repo/channel which has the recipe you're after), and refer to it by plain name in shell.nix -- version identifiers are thus unnecessary. I'm attempting to suggest a small functionality patch to enable a slightly improved answer good for FAQ, to help people landing on these threads (as I have) after realizing "Nix is just what I need, it's better than Gentoo (Prefix)! oh wait... shell.nix can't have version specifiers? and the Nix recipe store has recipes for fewer versions than in Gentoo?".

The goal is to be able to answer: yes, Nix supports specifying versions (not range constraints!) in shell.nix (e.g, via cmake=3.3) and Nix will build that version of the package as long as there is a recipe for that version in your recipe store; but don't expect a binary package because only one version is maintained and built; and Nix doesn't resolve versions from version constraints (a la Portage). This seems simpler to grasp and precludes getting lost in discussions about mining VCS history and channels and pinning recipe stores.

Introducing a dependency between Nix and the version control system of the recipe store does not seem right. VCS history mining (and tools to do it) enters this discussion only due to the choice to do version bumps in-place via an edit instead of via a copy of the build recipe file. Example: updating pkg from 1.1 to 1.2 involves editing the tarball hash in the build recipe in existing pkg/1.1.nix file and renaming it to pkg/1.2.nix. Instead, if you left pkg/1.1.nix in the repo, you would eliminate the dirty proposition of searching VCS history for that pkg/1.1.nix.

> Communities like Ruby, Python, etc. provide dozens of versions going back decades, despite the fact they are no longer maintained, so why not Nix?

This. Upstreams host heavy tarballs for all versions, language-specific package repos (pip, cargo, etc) host all versions, on their infrastructure. Nixpkgs hosts light build recipes (on free Github). Would it be doable to let Nixpkgs host recipes for any versions that anyone cared to contribute a recipe for, whether older or newer than the current curated version? The advantage of hosting in the centralized Nixpkgs repo rather than in my private repo is to reduce duplication of effort -- to save the next person the trouble of writing the recipe of a version, i.e. hunting down the deps, figuring out which build config flags changed, and working around compilation/linking issues. Obviously there's no guarantee that what built against package set I used will build against your package set, but one is a very good starting point for the other.

> but in NixPkgs we choose to restrict the number of maintained versions (which has been discussed at length in these threads),

In contrast to infeasible cost of maintaining/building/testing of packages in infinite combinations, the cost of hosting recipes is negligible, isn't it? Hosting .nix files doesn't involve building them at all. Nobody expects that someone will build+test+maintain every random combination of versions I happen to need and provide binary packages for me! What's asked of Nix is a way to easily build and use any version, for which there is a recipe, against a package set I define. The only maintenance cost added by more .nix files is the refactoring cost when something in Nix language or in shared .nix module changes that requires all .nix files to be updated; adding more versions in each package does increase this cost, but such changes are already costly undertakings, doesn't seem like situation would worsen prohibitively, no?

Gentoo follows a policy that's half-way there: minor version bumps are edit+rename (like in Nix), major ones are copy(+edit). So in Gentoo like in Nix, recipe being in repo implies the software is maintained against rest of recipes in repo. (I'm arguing against this here.) Also, Gentoo cannot keep .ebuilds, because more versions increase complexity of the constraint satisfaction problem that Portage has to solve (figure out a collection of versions that satisfy version constraints in dependencies declared by build recipes). This problem does not arise with Nix by design, and I am not trying to introduce it with making versions first-class.

If we decouple hosting of recipes from the curating a coherent set of packages, then what is missing is hardly much:

1. Policy change to keep .nix for all versions in the repo instead of edit+rename. To reduce bloat, add some facilities in the recipe language/API for associating the same recipe with multiple versions (i.e. define tarball urls+hashes for more than one version, so similar effect to creating multiple symlinks to same .ebuild file in Gentoo). Also, factoring common logic shared across recipes for related versions into modules would reduce duplication.

2. A mechanism for marking one of the versions as the one that's part of the curated package set to be built for the binary cache (doesn't have to be the latest one).

3. First-class status for version specifications so that build recipes can declare what version they build (they already do), and so that shell.nix and such can force a version, like cmake==3.3 (no ranges!), and so that Nix can resolve such a versioned pkg identifier to the .nix build recipe. IIUC, the implementation for this is virtually identical to implementation of version as part of name, like cmake_3_3, the benefit is just that the information is now structured, so that search queries can use name and version in intuitive ways (e.g. search my store for recipes for cmake <3.0, instead of some regex relying on naming convention), and so that identifiers in shell.nix are more consistent (instead of, e.g., gcc6 and foo_3_1). Identifiers without a version resolve to the ONE curated version as they do now. Unlike in Portage (and Pip?), this does NOT create a constraint satisfaction problem of automatically choosing versions given constraints. There are no constraints, just a way to identify build recipes by (name, version) instead of by (astringwithnameandversion).

4. [optional bonus] Allow recipes to specify version ranges for documentation and checking purposes only (not for automatic dependency resolution!). A recipe can declare cmake>=3.3. This constraint does NOT affect resolution into a version (resolved version would be either the curated version as it is now, or the version set in shell.nix with versioned identifiers, like cmake=3.4). However, Nix may check the resolved version against these constraints, and a failure can be reported if you're trying to select cmake=2.0 but something you're pulling in declares cmake>=3.3. This implies that the versions in the curated set will always satisfy all such constraints present within that same set.

Would this superficial improvement not resolve these threads?
