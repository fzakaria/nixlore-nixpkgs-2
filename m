From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callHackageDirect of package leads to infinite recursion
Date: Sat, 22 May 2021 18:36:10 +0000
Message-ID: <123913.c846447425@nixpkgs.nixlore.dev>
In-Reply-To: <123913@nixpkgs.nixlore.dev>
References: <123913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123913#issuecomment-846447425
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such issues are unavoidable: Package authors introduce circular dependencies via tests, but because we run the tests inside the main derivation we have to deal with circular dependencies cabal or stack just can ignore (because they never run tests on the dependencies they install).

Theoretically we could make tests a separate derivation from the main package, but would be a long term goal to work towards and may very well have other downsides.

If you have any suggestions on circular dependencies in the haskell infrastructure and improving the UX related to it, please open another issue!
