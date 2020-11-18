From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python needs splicing
Date: Wed, 18 Nov 2020 08:13:46 +0000
Message-ID: <104135.c729512891@nixpkgs.nixlore.dev>
In-Reply-To: <104135@nixpkgs.nixlore.dev>
References: <104135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104135#issuecomment-729512891
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 

> Grep __splicedPackages so see the nasty stuff the Haskell and xorg package sets do today, that's what we need to cargo cult.

I think this is the code you're talking about in the Haskell stuff:

https://github.com/NixOS/nixpkgs/blob/9a38c3a11b8db6c20611e536236d3b4831ef4498/pkgs/development/haskell-modules/make-package-set.nix#L99-L114

Is there some documentation around this?  I feel like I am missing the larger picture around this, including what sort of derivations should actually make use of this functionality, how it is implemented under the hood, and what the relationship is to things like `pkgsBuildBuild`, `pkgsHostTarget`, `nativeBuildInputs`, etc.  I'd be happy with even just a blog post or a video from a presentation about it!

The only documentation I've found is a comment in splice.nix, but it doesn't really give a lot to go on:

https://github.com/NixOS/nixpkgs/blob/9a38c3a11b8db6c20611e536236d3b4831ef4498/pkgs/top-level/splice.nix#L1-L23
