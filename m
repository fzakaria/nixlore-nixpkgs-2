From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: add mechanism to add meta.mainProgram
Date: Sat, 07 May 2022 07:45:24 +0000
Message-ID: <171895.c1120158000@nixpkgs.nixlore.dev>
In-Reply-To: <171895@nixpkgs.nixlore.dev>
References: <171895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171895#issuecomment-1120158000
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should reject this PR. This adds a lot of data to be manually maintained when this task can completely automated away by adding it as a [feature to cabal2nix](https://github.com/NixOS/cabal2nix/issues/541) which has all the necessary data available, since the cabal files list all available executables.

With this solution, updating the list requires building / downloading all packages that have `isExecutable` set and checking manually or looking at the respective cabal files. This is much less maintainable than having not to worry about it as all because it is set in the automatically generated package set.

(As a side note: `overrideAttrs` should not be used here, since subsequent `overrideCabal` calls would revert its changes.)
