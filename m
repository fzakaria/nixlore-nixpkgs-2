From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Tue, 12 Apr 2022 03:21:31 +0000
Message-ID: <166879.rc847908514@nixpkgs.nixlore.dev>
In-Reply-To: <166879.rc847783773@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev> <166879.rc847783773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#discussion_r847908514
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -68,6 +68,28 @@ rec {
>        useAndroidPrebuilt = false;
>        useiOSPrebuilt = false;
>  
> +      needsLibtoolUsrBinFileFix = isCross: with final;

@SuperSandro2000, thank you so much for taking the time to review this PR (and my others too, but this one especially).  I really appreciate it; this is the PR I was afraid would get stuck in limbo forever.

> Suggestion: How about we always fix this to not needing to keep track of this and in projects?

I would prefer this too.  I was trying to minimize rebuilds, but in hindsight maintainability matters more.

If the fix is applied on all platforms then this definitely needs to go into staging.  The good news: if this goes into staging it can build off of #167071, which will make this PR much shorter.

I will incorporate your other feedback, switch branches, and remove the parts that are no longer necessary after #167071.

Again, thank you so much for wading into this complicated issue and taking the time to understand what's going on here!
