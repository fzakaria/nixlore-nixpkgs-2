From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Sun, 08 Jan 2023 07:48:25 +0000
Message-ID: <209063.rc1064096930@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062973605@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062973605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1064096930
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -9,14 +9,11 @@
>  # is used to build all other packages (including the bootstrapFiles).
>  #
>  # Goals of the bootstrap process:

> Great! Please break those out into a standalone PR and let's get them merged.

They were broken out. The list is at https://github.com/NixOS/nixpkgs/issues/208412#issuecomment-1371211147

> No, they're not well-isolated.

Can you be more specific? What are the dependencies that will require you to change things you won't be able to do perform or easily diagnose?

> Also, https://github.com/NixOS/nixpkgs/commit/6e67eab46ff503bbb99bf51801dd0cd9c4027ae8 is more than 39 lines of changes.

39 lines needs a roll back. I can make it 39 lines and reintroduce back trivial rebuilds for `xz` and friends. They are trivial fixes though, I don't think it's necessary, but I can make redundancy removal a separate PR as well.

> It's very easy for external code to become dependent upon the existence of the extra stage due to laziness and evaluation order.

Can you give more specific of dependency you have in mind and why it will be hard to fix? In any case I will give my help and will spend the time to fix those issues in the future.

> If https://github.com/NixOS/nixpkgs/commit/6e67eab46ff503bbb99bf51801dd0cd9c4027ae8 is truly "well isolated" it should be easy to make them conditional and enabled only on aarch64.

I want every arch to benefit from `libgcc_s.so.1` to match `gcc` version and have `glibc` built by non-bootstrap compiler.  I very specifically sent out https://github.com/NixOS/nixpkgs/pull/208478 to get a consensus that state of today's `glibc` is a violation of the principles. This PR fixes it. aarch64 linakge fix is a natural outcome of it.

> My smaller concern is the fact that you're copy-and-pasting large blocks of code (which you [admit you don't understand!](https://github.com/NixOS/nixpkgs/pull/209063/commits/6e67eab46ff503bbb99bf51801dd0cd9c4027ae8#r1063095582)) instead of at the very least factoring out the common expression. 

I don't understand the implications of removing static library overrides and would like to clean them up separately. I have vague understanding why they are there. I'll reiterate again: I will spend time to clean them up when/if this PR is merged. Switching from shared to static is not a small task as dynamic linking during stdenv bootstrap is very fragile due to incorrect library lookup paths. I expect to spend a lot of time on it. Moving `libstdc++.so` (the part if this  PR) is a clear example of that. It will need to be done for every gcc library it uses. I think this PR is big enough on it's own.

> I mean... come on, do you want to work on a codebase where people do stuff like that?

I am not just willing to work on that. I want to improve it in very short term future. I don't think that trivial copy if a `gcc` attribute is the problem for those who work on the bootstrap of linux for hacking. I want to think this PR shows it very clearly.

> Nixpkgs is a pleasure to work on because it doesn't have any of that. Maybe in the "leaf packages", but definitely not in stdenv or lib.

I would like to think this PR would not inhibit anyone to work on bootstrap stdenv and would not make it less straightforward to reason about. If I read between the lines this PR makes something harder for you to work on. Can you, maybe, elaborate? Or is your concern only extra overhead it pulls in?
