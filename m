From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Fri, 22 Jan 2021 17:10:04 +0000
Message-ID: <100655.c765559912@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-765559912
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ashkitten,

First of all, thanks for testing it! It's indeed good that we try different machines.

About the issue, the problem is that the the other libraries in `pressure-vessel/lib`, in particular to your log, libgio-2.0.so.0 -> libgmodule-2.0.so.0, don't have `RUNPATH`. The reason it worked on my machine is because I had some leftovers from a previous attempt that did have `RUNPATH` set. I can think of one fix for this:

- Add `$ORIGIN` to the `RUNPATH`of the libraries bundled with pressure-vessel. @smcv, would there be a problem with that? Just to be clear, this:

    > On a slightly different note, wouldn't you want the libraries for `soldier` to include `RUNPATH ${ORIGIN}`, so that they prefer the co-located curated libraries?

    is not what I'm asking about. Just when bundling the libraries used by `pressure-vessel/bin`, can they be modified to look in their own directory for their dependencies? I noticed that the binaries already have `RUNPATH` point to pressure-vessel's lib directory. I imagine setting the libraries they will look for to also prefer a bundled version shouldn't be an issue, but maybe there's something I'm missing.

Also, an unrelated problem you will face if you try to patchelf the libraries temporarily, is that I used a newer version of glib for my build than is bundled with pressure-vessel. And for this, I don't have a solution yet. I tried getting the old glib pressure-vessel links against, but for some reason it doesn't build. I tried all morning before deciding to give this update. This issue should not be present if pressure-vessel is built in the depot, but I'd like more people to test it before we get to that. I will try replacing the bundled libraries with newer versions for now, just to see if there aren't more problems.
