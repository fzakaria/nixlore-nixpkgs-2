From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sun, 09 Jan 2022 11:34:41 +0000
Message-ID: <140774.c1008280587@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1008280587
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now got a patch that removes the hard-coded paths and just relies on environment variables for finding the symbols exposed by `Paths_`.  As a compromise, we could use that without any modificaiton to the generic builder and just accept the fact that Haskell packages that use `Data-Files` in their cabal files will be broken (which AFAICS isn't that many), but at least we can get packages built. Note: this approach does allow `ghcid` to build and function on my machine.
