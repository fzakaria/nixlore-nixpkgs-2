From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Fri, 25 Dec 2020 07:45:55 +0000
Message-ID: <107539.c751199977@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-751199977
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You will still not be able to nix-instantiate Nixpkgs in the current sense, because on any given platform _some_ packages fail to evaluate if only because they are for a different platform.

They fail in a well behaved manner that even print a helpful message telling me why it can't eval.

I can also still type check it (e.g. `lib.isDerivation pkgs.firefox` works on my mac), have a look at its meta to find out whether it's supported on my platform, look at its description and all its other attributes like inputs, source etc. etc. Basically everything works but instantiating it fully.  
I'm not sure how precisely this works but I think you're allowed to eval the entire attrset but aren't allowed to make a derivation out of it.

Contrast this to things I can't even begin to touch with `tryEval` like `pkgs.androidndkPkgs_9_0`, yeah...

This was also more of a "stretch goal", something I'd like to see on top of the other proposed changes. Should've worded that clearer.

> if everything that's not a package is going to be overlaid back into pkgs, what's the point of adding a layer of indirection?

That there is a trivial way to make an attrset of just packages without all the other stuff. Currently, there is no way to know whether something under pkgs is a package, subset, function or can even be evaluated.

Instead of only having a messy set, I'd like a bunch of clean sets with clear purposes and boundaries between them. For compatibility and convenience sake, I'd then like to re-create the messy set by combining the clean ones.

What we gain by that is having these clean sets and using them to organise our huge amount of packages moving forward so that we don't go back to having such a mess.

> I would still want to access non-packages when importing nixpkgs directly.

Good point. Things like lib or other entry points to non-package sets should remain. They should be declared outside the "real" pkgs set though of course and only "overlaid" for convenience.

> Would the set that only contains packages be available through `pkgs.pkgs`?

I don't think that'd work as pkgs is nixpkgs itself I think and you need nixpkgs to have a `pkgs` attribute to reach the top-level.

Have a look at `pkgs.pkgs.pkgs.pkgs.pkgs.pkgs.pkgs.pkgs.pkgs.` ;)
