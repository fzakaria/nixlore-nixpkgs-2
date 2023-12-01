From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC 140 migration plan
Date: Fri, 01 Dec 2023 21:44:28 +0000
Message-ID: <258650.c1836818552@nixpkgs.nixlore.dev>
In-Reply-To: <258650@nixpkgs.nixlore.dev>
References: <258650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258650#issuecomment-1836818552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have plenty of automation that gets broken constantly because there is no reliable way to map from attrnames to files.

There will be now for packages that are in this but there will be still plenty of interesting packages left, especially the more complicated ones.

> Overlays get silently disabled when I rebase nixpkgs because there's no restrictions on what code can see which files -- I can't count the number of times my override-patches have been silently dropped because somebody rewired `all-packages.nix` and found a new way to reference the package's definition without going through the attrname I'd overridden. It's madness.

Except for versioned attrs people should create aliases which should make this manageable.

I also have a [good forest of extra commits](https://github.com/NixOS/nixpkgs/compare/nixos-unstable...SuperSandro2000:nixpkgs:nixos-unstable) and overlays and I mostly touch them when things changed in the exact same files I was changing. Changing some things with overrides is a bit more complicated than directly touching the code especially if you plan to upstream it anyway.

With this change still everything sees everything. I don't see how that definitely solves your problems.

> We don't have package owners. Everybody is allowed to submit PRs against any package.

If I tell that some people about some of their beloved packages then they would walk up the next wall.

Also this contradicts what you wrote below. If anyone can change anything at will then sure things break for others break left, right and center. Be it your overlays or my commits.
