From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Advanced options
Date: Mon, 09 Oct 2023 16:00:09 +0000
Message-ID: <257300.c1753278129@nixpkgs.nixlore.dev>
In-Reply-To: <257300@nixpkgs.nixlore.dev>
References: <257300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257300#issuecomment-1753278129
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a better alternative is to provide links to coherent introductory documentation as part of the search results?

I really like this.

This was my personal evolution as a NixOS user:

1. Start by reading the official documentation: the manual! The Configuration section has so many cool things you can do with NixOS - filesystems, GNOME, Kubernetes, oh my!
2. ...wait, it's only this list of 50 things? That's all you can do with NixOS?!?
3. Oh good, the manual is just incomplete, there's search.nixos.org to the rescue.
4. Y'know, searching `man configuration.nix` is easier, doesn't lag like the manual, and keeps the options sorted.

What I want as a user is to search for some topic of interest - say, "nat64" - and get a short list of results broken out by package, **module**, and then individual options if they aren't part of the modules already returned.

For example, I'd expect `nat64` to return:

- Modules: `networking.jool` (because it's _in the description_ of the `enable` option; arguably, "nat64" should be a _keyword_ of this module)
- Options: `services.tayga.tunDevice` (because it's the only option that's _not_ in `networking.jool` that mentions "nat64")
- Packages: `tayga`, `jool-cli`, `tnat64`, `jool` (but not the several dozen entries for each kernel package set)

Naturally, I would click on the module. And I would expect to see a tree view of this module's options and descriptions, with a heading at the top of the page that highlights at a minimum the `enable` description (which is good for that module) and preferably more introductory documentation that explains the module with examples. I see this as a convergence of the content that's currently split across the manual and the wiki.
