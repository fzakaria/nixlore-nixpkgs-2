From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Thu, 02 Feb 2023 20:30:30 +0000
Message-ID: <181242.c1414335548@nixpkgs.nixlore.dev>
In-Reply-To: <181242@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#issuecomment-1414335548
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I kind of wanna question why such a trivial utility needs to have such a non trivial dependency tree and can't be built with GHC 9.* despite being released like yesterday?

@sternenseemann I think it's tied to the Cabal library and therefore requires lots of updates each new release after reading [this](https://github.com/NorfairKing/cabal2json/issues/6#issuecomment-1352716593):

> cabal2json should be updated to support newer versions of the cabal lib.

However the suggestion below that comment seems like it could free that library of that constraint maybe?

> Maybe you can just depend on Cabal-syntax in the future. This package was singled out from Cabal to give third-party tools a bit more lightweight dependency.

I'm not really sure though.
