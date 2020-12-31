From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Thu, 31 Dec 2020 10:59:06 +0000
Message-ID: <107539.c752924470@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-752924470
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> We still have some packages that behave like that
>
>> I think as long as we have those it is fine for the fail-early attribute to do the immediate abort; 
>
>That is precisely what I'd like to see changed in that "stretch goal". Quote:
>
>>> Completely broken or highly experimental stuff belongs elsewhere IMO.
>
>If those packages didn't exist or were confined to well-defined places, we wouldn't need `AAAAAASomeThingsFailToEvaluate` in the main `pkgs` set.

Nope, the _packages_ are neither completely broken not experimental. They work just fine when imported into a different package subset. Their inclusion in the wrong subset is kind of broken, but well, it is the simplest way to manage language ecosystems for multiple language versions.

If you think precondition violation should be done via meta.broken and not via assertions, there is another old issue (without much consensus or traction).

>> filtering for being a function
>
>Assuming we can type-check all attrs, yes, that'd *work*.
>
>It wouldn't be particularly tidy and more complicated than it needs to be though and I'm not a fan of that.

The problem is: even the part of your proposal that is clearly a useful uniformisation, and would need only localised changes, has somehow failed to gain traction previously. For the large overhauls the only benefit described is that it would look subjectively cleaner. Peronslaly, I am weakly in favour of reviving the assert-avoidance proposal, and in weakly favour of adding metadata for subsets, but opposed to splitting in Nixpkgs what can be just filtered by an external function if the cleanups succeed.

And if even the uniformisation/metadata proposals fail, then the split is not enough anyway.

>> filtering or recursion for being a sub-package-set
>
>How would you find out whether something is a set of packages? Typecheck recursively?  
>That'd fail at `pkgs.broken.AAAAAASomeThingsFailToEvaluate`.
>
>Also, some sets in pkgs contain packages, wrappers, generators and even functions at the same time. What kind of set are those?
>
>> Here functions overlap with generators and wrappers overlap half with generators and half with pkgs, right?
>
>The wave function collapsing inside my flash drive also overlaps with "it stores cat pictures" but that doesn't make it a helpful description.

I think a classification should include some discussion of overlaps of the classes listed on equal footing. If it does not, well, is there any evidence it is a useful classification?
