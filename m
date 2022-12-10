From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emanote: patch out erroneous runtime deps due to cabal _Path module
Date: Sat, 10 Dec 2022 01:22:25 +0000
Message-ID: <204675.c1344964117@nixpkgs.nixlore.dev>
In-Reply-To: <204675@nixpkgs.nixlore.dev>
References: <204675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204675#issuecomment-1344964117
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @edrex generally the Haskell derivations in nixpkgs build all build outputs of a package, i.e. the library (if it exists) and all executables. This makes a lot of sense because in most Haskell packages the executable depends on the library, so it is needed for compilation. (There is a flag in our mkDerivation script to disable building the library, but for the before mentioned reason that will result in a build fail for most packages.)
When we use the justStaticExecutables function, the executables get linked statically and after that the library gets removed. This happens to reduce closure size, because the library contains references to store paths not needed by the statically linked executable. We cannot simply not build the library because it is needed at compile time.
