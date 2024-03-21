From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/adapters.nix: Fix for overlay style arguments
Date: Thu, 21 Mar 2024 13:33:10 +0000
Message-ID: <176385.c2012312679@nixpkgs.nixlore.dev>
In-Reply-To: <176385@nixpkgs.nixlore.dev>
References: <176385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176385#issuecomment-2012312679
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've spent some two hours on this and haven't found a solution.
My observations:
- It's a stack overflow, not an infinite recursion. There's a difference: it doesn't return to the same thunk. Maybe this is why my usual debugging techniques didn't work.
- Minor cleanup: #297711
- I suspected that the runtime type check to see if the `overrideAttrs` callback is arity 1 or 2 was to blame, but either that assumption was wrong, or I made a mistake while turning more calls into arity 2.
- This also did not help: #297716, but I've cleaned it up anyway, because it might help with performance.
