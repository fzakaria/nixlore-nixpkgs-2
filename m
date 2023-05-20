From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 9.8 -> 10.0
Date: Sat, 20 May 2023 22:30:56 +0000
Message-ID: <218014.rc1199667557@nixpkgs.nixlore.dev>
In-Reply-To: <218014.rc1199657772@nixpkgs.nixlore.dev>
References: <218014@nixpkgs.nixlore.dev> <218014.rc1199657772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218014#discussion_r1199667557
X-GitHub-Login: 7c6f434c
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

Are there any drawbacks to using that `bootstrap` script?
