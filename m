From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Thu, 04 Apr 2024 16:59:42 +0000
Message-ID: <243619.c2037727394@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-2037727394
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the wrappers, looking through the code I can see that the settings file
https://github.com/NixOS/nixpkgs/blob/4e0921f5217f18d92373b4c9d5a8b9ee0ad62085/pkgs/development/compilers/ghc/9.4.8.nix#L378-L389 is supposed to be populated with the host platform's tools (`installCC` comes from `pkgsHostTarget`). 

Do I understand correctly that the wrappers used in `pkgsHostTarget` are to blame? So (without looking at the details) this is fixed by https://github.com/NixOS/nixpkgs/pull/173952 for binutils?

If this is the case, then this seems a bit orthogonal and I would not block the PR because of this, but I'll let the maintainer decide.

Also is the following still true or outdated, at least for the tools patched in the postInstall? 
https://github.com/NixOS/nixpkgs/blob/08b9151ed40350725eb40b1fe96b0b86304a654b/pkgs/development/compilers/ghc/9.4.8.nix#L168-L170

As mentioned before, at least LLVM seems to be still leaking, so maybe the `postInstall` should also patch the settings file to use LLVM from `pkgsHostTaret`?
