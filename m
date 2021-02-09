From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.readline: fix Setup.hs to work with Cabal 3
Date: Tue, 09 Feb 2021 05:45:15 +0000
Message-ID: <111985.rc572608844@nixpkgs.nixlore.dev>
In-Reply-To: <111985.rc570816187@nixpkgs.nixlore.dev>
References: <111985@nixpkgs.nixlore.dev> <111985.rc570816187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111985#discussion_r572608844
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch b/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch
> @@ -0,0 +1,8 @@
> +--- a/Setup.hs	2021-02-04 14:01:09.557970245 +0100

I guess we could say that the issue is that the package doesn't limit the version of Cabal here: 

http://hackage.haskell.org/package/readline-1.0.3.0/src/readline.cabal

So a proper non invasive fix would be to edit the cabal file and state that Cabal version has to be lower than 3. Will nixpkgs build it with Cabal 2 if I changed that? I got the impression that the Cabal version is not configurable, but I may be wrong abou tthat.

I can't really find what upstream is for this package, I haven't seen any link to the source code other than the package uploaded to hackage.
