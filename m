From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.2.0 -> 7.0.0
Date: Tue, 22 Mar 2022 19:43:09 +0000
Message-ID: <165291.c1075564200@nixpkgs.nixlore.dev>
In-Reply-To: <165291@nixpkgs.nixlore.dev>
References: <165291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165291#issuecomment-1075564200
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `utimensat` patch shouldn't hurt anything, so I don't think there's a problem with leaving that in

Agreed.

> Is the overall plan to just `fetchpatch, revert` all the new clipboard and incompatible macOS stuff until it builds?

I don't have a plan, which is why I've been trying to get attention to this PR.  i'd rather not revert that many commits because lots of them touch code that's shared with Linux, so we'd have to do it conditionally on platform, which makes my job as maintainer harder.  And there are _loads_ of them, so I don't think it's sustainable to revert 10 commits on macOS this release, 20 next release, and so on.

So I think what we need is for an x86_64-darwin user to come up with a patch that makes it build, either by using older APIs, deleting Darwin-specific clipboard code, or updating the macOS SDK.
