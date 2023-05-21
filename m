From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 9.8 -> 10.0
Date: Sun, 21 May 2023 14:38:58 +0000
Message-ID: <218014.rc1199778719@nixpkgs.nixlore.dev>
In-Reply-To: <218014.rc1199657772@nixpkgs.nixlore.dev>
References: <218014@nixpkgs.nixlore.dev> <218014.rc1199657772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218014#discussion_r1199778719
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
> @@ -8,87 +8,45 @@
> [...]
> +    # After updating smypow to (https://github.com/sagemath/sage/issues/3360)
> +    # we can now set the cache dir to be within the .sage directory. This is
> +    # not strictly necessary, but keeps us from littering in the user's HOME.
> +    ./patches/sympow-cache.patch
> +
> +    # We don't run the documentation bootstrap script, so we don't have a list
> +    # of Sage-the-distribution SPKGs. Remove doc references to them.
> +    ./patches/dont-reference-spkg.patch

The root bootstrap script requires network, so it is a no go. The doc bootstrap script, which generates a page of documentation for each external package required by Sage, expects to be called from the root one and reuses some of its infrastructure to list packages, but with a couple of hacks it runs by itself.

The main drawback is conceptual: it uses spkg information from Sage-the-distribution (the `build` directory), but it's not too bad since it's just package names and versions which are contained in the main Sage repository. It's just a bit unfortunate that part of the upstream documentation (the section on how to use the GitHub CLI) now has links to the spkg section of the manual, requiring us to either not ignore the `build` directory or patch the references away.

I've pushed a commit that runs the doc bootstrap script (but not the root one). The previous version of the update, which this comment thread is based on, just manually patched the (single) spkg reference away from the developer documentation. Either solution is fine by me.
