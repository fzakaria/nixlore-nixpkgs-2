From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Sun, 08 Jan 2023 01:21:44 +0000
Message-ID: <209063.rc1064067562@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062973605@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062973605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1064067562
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -9,14 +9,11 @@
>  # is used to build all other packages (including the bootstrapFiles).
>  #
>  # Goals of the bootstrap process:

> The other changes do not need to be rolled back and are quality-of-life improvements.

Great!  Please break those out into a standalone PR and let's get them merged.  I have no problems with any of those.  I would be happy to immediately approve a PR with those three commits.

> 39 lines of well isolated change.

No, they're not well-isolated.  Also, 6e67eab46ff503bbb99bf51801dd0cd9c4027ae8 is more than 39 lines of changes.

It's very easy for external code to become dependent upon the existence of the extra stage due to laziness and evaluation order.  Since you're making this change *globally* across all non-aarch64 platforms nobody will be using the pre-PR codepath, so we will never know if it breaks.  This is my main objection.

If 6e67eab46ff503bbb99bf51801dd0cd9c4027ae8 is truly "well isolated" it should be easy to make them conditional and enabled **only on aarch64**.  This way we will be constantly testing our ability to revert this change (every x86_64 rebuild will verify that).  If you did that -- make *all* the changes in 6e67eab46ff503bbb99bf51801dd0cd9c4027ae8 conditional on `isAarch64` -- I would would be a lot less worried about this approach.

My smaller concern is the fact that you're copy-and-pasting large blocks of code (which you [admit you don't understand!](https://github.com/NixOS/nixpkgs/pull/209063/commits/6e67eab46ff503bbb99bf51801dd0cd9c4027ae8#r1063095582)) instead of at the very least factoring out the common expression.  **I mean... come on, do you want to work on a codebase where people do stuff like that?  Nixpkgs is a pleasure to work on because it doesn't have any of that.**  Maybe in the "leaf packages", but definitely not in stdenv or lib.
