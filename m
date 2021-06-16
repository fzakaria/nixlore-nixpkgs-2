From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix: wrap with runtime dependencies
Date: Wed, 16 Jun 2021 17:22:30 +0000
Message-ID: <127107.c862566134@nixpkgs.nixlore.dev>
In-Reply-To: <127107@nixpkgs.nixlore.dev>
References: <127107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127107#issuecomment-862566134
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open Questions:

* Was there a genuine need for cabal2nix-unwrapped or is it okay to retire?
  
* Should we use `wrapProgram --suffix` to somewhat preserve the behavior  
  of cabal2nix-unwrapped, i. e. it using `nix-prefetch-*` from the environment.
  
To do:
 
* Write a changelog entry 

Alternative approaches:

* Use `pkgs.cabal2nix` in `make-package-set.nix` instead of `haskellPackages.cabal2nix`

What do you guys thing @NixOS/haskell?
