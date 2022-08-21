From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Sun, 21 Aug 2022 22:31:19 +0000
Message-ID: <168213.c1221633099@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1221633099
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After using this for the past few months I continue to encounter intermittent segfaults from the `downloads.haskell.org`-supplied GHC binaries for 8.6.5.  The segfaults are extremely nondeterministic.  I've always been able to proceed by simply retrying (never more than 10 attempts).

Once that compiler builds a ghc-8.10.7 from source, everything is completely reliable.

Unfortunately that 8.6.5 binary is the *only* powerpc64le binary I can find on `downloads.haskell.org`.

@sternenseemann, would it be acceptable for me update this expression to `patchelf` a binary from Debian?  If so, are there any constraints I should observe while attempting to make this work, like "must be older/newer than version X"?  My instinct would be to start with the oldest binary I can find which nixpkgs is able to use, in order to maximize the number of GHC versions which can be built from it.

I haven't tried this yet, but wanted to check if there would be any policy obstacles before I sink a bunch of time into this.
