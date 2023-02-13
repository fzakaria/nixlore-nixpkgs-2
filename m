From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: add callFile to make it more convenient to call files
Date: Mon, 13 Feb 2023 08:34:14 +0000
Message-ID: <215751.c1427541248@nixpkgs.nixlore.dev>
In-Reply-To: <215751@nixpkgs.nixlore.dev>
References: <215751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215751#issuecomment-1427541248
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#215156 is totally awesome, thank you so much.

Regarding this PR, I totally agree in principle, but right now if people forget to update these `jq`-generated lists (like [I did](https://github.com/NixOS/nixpkgs/pull/209870/commits/b5c46c97c9ca53fa8ef7d123ab6b28d39fd0a68e) [twice](https://github.com/NixOS/nixpkgs/pull/209870/commits/7aacac89c3a0248a7a74a8827a2dd4d8b5c6a9a8)) there is no error message and the failure mode is really hard to troubleshoot due to the multiple layers of default arguments.

Is there any chance I could talk you into reverting this, at least temporarily?  It's new enough (less than 24 hours old) that it will revert cleanly right now.  But that won't be the case for much longer.

After looking at how Nix handles default arguments, and Tvix's reconstruction of the rules, I'm beginning to think that the only sane way to get the automatic behavior we are after here is to use `lib.newScope` like `pkgs/top-level/all-packages.nix` does.

**I volunteer to implement this,** but:

1. I am super-backlogged right now for at least the next week, and probably more like two weeks
2. I need to prioritize #209870 until it reaches some sort of conclusion
