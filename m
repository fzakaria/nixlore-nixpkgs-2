From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Mon, 21 Mar 2022 10:57:08 +0000
Message-ID: <161158.rc830975450@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc830671485@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc830671485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r830975450
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -93,6 +93,26 @@ rec {
>      config = "mipsel-unknown-linux-gnu";
>    } // platforms.fuloong2f_n32;
>  
> +  # MIPS ABI table transcribed from here: https://wiki.debian.org/Multiarch/Tuples
> +
> +  # can execute on 32bit chip
> +  mips-linux-gnu                = { config = "mips-linux-gnu";                } // platforms.gcc_mips32r2_o32;

There are approximately 182 licenses in `licenses.nix`, none of which can be "tested in an way".  This is okay, because they aren't code; they are us teaching Nix about a list of things that exists outside of Nix, in the real world.

The mips 5-tuple table is the same thing, but for chips instead of legal documents.  Don't think of it as executable code.

Sorry to see that you [got frustrated so quickly](https://github.com/NixOS/nixpkgs/pull/165020#issuecomment-1073697553) with trying to add a new platform to nixpkgs.  I found the experience very frustrating too.

I have also found the nixpkgs process for merging complex, multi-commit changes (like the mips64el support) to be frustrating.  Reviewers very sensibly ask that large and complex changes be broken up into multiple PRs, but GitHub totally fails to provide any kind of dependency tracking between bugs (kerneldev workflow handles this easily with the notion of a "patch series").  Since PRs that do not evaluate correctly tend to not attract any reviews, the person submitting a complex multi-PR changeset basically has to wait for each one to be merged before submitting the next.  Technically you can submit them all at once, like I did, but there is no benefit to doing this when you have a long dependency chain: only the first PR in the chain will evaluate correctly; the rest will not evaluate (due to the earlier one not yet being merged), so those will fail CI and not be reviewed until the early one gets merged and then the submitter goes back and manually rebases all the later PRs.  So really there is no benefit to submitting them all at once.  The submitter has to manually submit them one at a time, waiting for each to merge before submitting the next.

To summarize: I think the nixpkgs-github process is optimized to attract "drive-by" one-liner patches from casual contributors (like my systemdSupport patches), at the cost of not being able to cope well with large/complex changes (like my mips64el patches) and refactorings (like cleaning up lib/systems/, which is... tangled) other than simple treewide search-and-replace.  I'm sure that optimizing for casual contributions helped nixpkgs grow fast early on, but it doesn't seem to be a good way to limit the growth of "technical debt".

Anyways, because of the headaches of managing not-yet-fully-merged multi-PR submissions, I'm going to wait for all of my mips64el work (#161162, #163401,  #161159, #164835, #161925, #161163) to get fully merged all the way to master, and bootstrap tarballs to be built, before I start working on any other mips tuples.  When I do, the little-endian ones will be first; in order to test big-endian I'll need to set up another machine with a big-endian kernel.

PS, an orthogonal problem is that PRs that deal with changes to non-package nix files (like `lib/*`) don't have a `meta.maintainer` who is obligated to review the PR, or at least give an idea of when they might get around to doing that.  So they kinda just sit around, with the massively-overburdened "default code owners" (edolstra, alyssais, etc) assigned.  I bet they get hundreds of review auto-requests per day, which is totally not scalable.
