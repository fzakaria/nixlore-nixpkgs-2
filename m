From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Fri, 26 Feb 2021 18:22:39 +0000
Message-ID: <107539.c786815023@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-786815023
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what kind of packages you're talking about here (an example would help).

Like Python packages which only work for PyPy or only for Python3 (note that PyPy for Python2 language is still supported upstream) or something like that.

And having multiple subsets with Python packages for different implementations of Python built form the same individual-package expressions — also with an option to pass an expression the Python package set and quickly pick to what Python it corresponds — is a feature, not a bug.

> I don't care how many issues about (somewhat) related problems there have been and how much traction they have gotten in the past.

Oh well, then you will a few months later when this still has a lively discussion and goes nowhere in practice.

> this is an issue

An issue, singular? I think you combine multiple complaints, and I prefer the current state to the proposed alternative re: subsets.

> subsets nested under derivations (e.g. emacs.pkgs).

So, what I see as definite cleanups that could be done in parallel and that I would support:

* convert everything to use `meta.broken` instead of assertions, at least on everything reachable from Nixpkgs
* make sure outPath only happens with derivations
* agree on some marker attributes for subsets, and make sure subsets-as-package-attributes are _direct_ attributes

Then what you want re: package enumeration should become possible to provide as a library function.

But then you will probably need to push ahead specific narrow kinds of changes so that you do not get stuck designing a huge treewide overhaul where even the plan will need a table of contents.

> AFAICT there is no overlap other than that some categories are more specific versions of others. I had assumed that's what you meant by "overlap".

Hm, you are right, all overlap cases are inclusion / «more-specific-version».

>> If it does not, well, is there any evidence it is a useful classification?

> None whatsoever. If you can provide a better one; feel free. As I said, those were just some suggestions off the top of my head.

Is there any evidence there is a classification that is actually useful?

> To get a list of working packages in Nixpkgs,

Which is not really well-specified, not useful to most, and definitely not worth giving up on something actually valuable, like subsets.
