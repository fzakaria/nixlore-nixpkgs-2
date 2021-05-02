From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sun, 02 May 2021 13:38:20 +0000
Message-ID: <121407.rc624696724@nixpkgs.nixlore.dev>
In-Reply-To: <121407.rc624681034@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.rc624681034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624696724
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -0,0 +1,209 @@
> [...]
> +    hoogle = all;
> +    hsdns = all;
> +    jailbreak-cabal = all;
> +    language-nix = all;
> +    nix-paths = all;
> +    titlecase = all;
> +  } // {
> +    mergeable = pkgs.releaseTools.aggregate {

We talked about this shortly in our meeting:

This is an aggregate job that contains all "important" Haskell packages.  If this is not passing, then we should _not_ merge haskell-updates into `master`.  In Hydra UI this shows up as a single job.
