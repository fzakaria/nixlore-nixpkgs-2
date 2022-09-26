From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nice to have: armv7l-linux binary GHC in 9.2 or 9.4 series
Date: Mon, 26 Sep 2022 19:31:23 +0000
Message-ID: <193058.c1258519949@nixpkgs.nixlore.dev>
In-Reply-To: <193058@nixpkgs.nixlore.dev>
References: <193058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193058#issuecomment-1258519949
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3\. @amjoseph-nixpkgs looked into reusing Debian's GHC packages as bootstrap seeds for GHC, but to no avail so far.

The main obstacle I hit is the fact that GHC writes absolute pathnames into its installed image in a very large number of places.  After patching all of the pathnames I could find, and running `patchelf`, I hit extremely cryptic glibc link errors involving `GLIBC_PRIVATE` which led me to believe that I'd either missed some pathnames or done something wrong with patchelf.

It's not impossible; it's just less attractive than a longer bootstrap chain.

Hydra has machines which `canExecute` `armv7l-linux`, so uploading a blessed `ghc924` built by Hydra to `tarballs.nixos.org` might be a better solution.  This is basically the same thing as `patchelf`ing Debian packages, except that we aren't outsourcing the build to Debian (could be viewed as a positive thing).

It's a bigger issue on platforms which none of Hydra's machines `canExecute`.
