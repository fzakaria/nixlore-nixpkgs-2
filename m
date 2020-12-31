From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Thu, 31 Dec 2020 07:20:17 +0000
Message-ID: <107539.c752873809@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-752873809
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We still have some packages that behave like that

> I think as long as we have those it is fine for the fail-early attribute to do the immediate abort; 

That is precisely what I'd like to see changed in that "stretch goal". Quote:

>> Completely broken or highly experimental stuff belongs elsewhere IMO.

If those packages didn't exist or were confined to well-defined places, we wouldn't need `AAAAAASomeThingsFailToEvaluate` in the main `pkgs` set.

> filtering for being a function

Assuming we can type-check all attrs, yes, that'd *work*.

It wouldn't be particularly tidy and more complicated than it needs to be though and I'm not a fan of that.

> filtering or recursion for being a sub-package-set

How would you find out whether something is a set of packages? Typecheck recursively?  
That'd fail at `pkgs.broken.AAAAAASomeThingsFailToEvaluate`.

Also, some sets in pkgs contain packages, wrappers, generators and even functions at the same time. What kind of set are those?

> Here functions overlap with generators and wrappers overlap half with generators and half with pkgs, right?

The wave function collapsing inside my flash drive also overlaps with "it stores cat pictures" but that doesn't make it a helpful description.
