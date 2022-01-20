From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unexpected dependencies when building docker image
Date: Thu, 20 Jan 2022 19:12:48 +0000
Message-ID: <155924.c1017836836@nixpkgs.nixlore.dev>
In-Reply-To: <155924@nixpkgs.nixlore.dev>
References: <155924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155924#issuecomment-1017836836
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All executables are statically linked against all their Haskell dependencies (`base`, … and even the library defined in your package). Static linking means all necessary code coming from the libraries is copied into the executable, instead of loading it dynamically at runtime from the original files. Thus when something is statically linked, we only need its dependencies at build time, not at run time.

For libraries you can't copy everything necessary into the library, since then you'll run into issues with the same function being defined in multiple libraries (e. g. `head` from base would be copied virtually everywhere, when building something you'd have a thousand conflicting `head`s). Therefore every library only contains the code it actually defines itself and we propagate all its dependencies, since when we later build an executable, we'll also need some code from dependencies of our dependencies into the executable.

In nixpkgs, executables are *always* statically linked, so naturally a cabal package without a library won't propagate GHC. All `justStaticExecutables` does is delete the `lib` directory from the output and disabling propagation of dependencies which accounts for the unwanted references. It doesn't change how the package is built per se.
