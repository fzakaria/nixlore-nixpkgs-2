From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Mon, 28 Mar 2022 22:39:20 +0000
Message-ID: <161098.c1081222403@nixpkgs.nixlore.dev>
In-Reply-To: <161098@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#issuecomment-1081222403
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This should have been brought up during the RFC discussion; it is too late now)
> Sure that's what the OSI folks like to think, but as far as how the term actually gets used in the real world

The OSI definition is for defining open-source *software*.  None of your counterexamples are software.  Frankly, this is the first time I've encountered anybody who disagreed with their definition of software "source code" -- even though some people disagree with their definition of "open source".

> _It's been over a year._

This PR has been open for barely a month.

Look I empathize with your urgency, I really do.  Your RFC is awesome and I agree with it 100%.  But this PR to implement the RFC...  I like it, but it creates a lot of confusion, particularly with the undocumented interaction where `meta.license` changes what `sourceProvenance` means.  It also means we've now got "what kind of software is this" (normal/firmware/bytecode) in two different places now: both in `licenses.nix` and `sourceType`.  And neither list of "kinds" is a subset of the other!

If you really want simple and straightforward, just say:

1. `meta.license` is the license of all source code used by the derivation (most people already assume this)
1. `meta.licenseOfNonSourceCodeBuildInputs` (with a better name) which is a list of `licenses.nix`-elements for all build inputs are software but are not source code.
   * `null` or undefined means "we haven't checked for these yet"
   * `[]` means "we checked and found none".

This is simple, straightforward, and unambiguous.  It leverages all the work that has already gone into cases like firmware in `licenses.nix`, it's totally orthogonal to `meta.licenses`, and it accomplishes the goals of the RFC.  There are no "philosophical corners" here; they're all kept in `licenses.nix` and not your problem if you do it this way.  You can immediately "mark the obvious cases" without having to classify them as bytecode or not.  If it is necessary an `unfreeBytecode` can be added to `licenses.nix` later on, mirroring `unfreeFirmware`.

You don't have to credit me in any way for this idea; I'm sure that I am not the first one to come up with it.  I don't want to take any credit away from you, even the slightest bit -- this is the only reason I haven't written up a PR for `meta.licenseOfNonSourceCodeBuildInputs` to show that it is "more M" in the sense of "MVP".

**I just fear that the PR in its current state will create a lot of confusion down the line.**
