From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] Haskell updates
Date: Tue, 25 May 2021 15:33:56 +0000
Message-ID: <123682.c847975298@nixpkgs.nixlore.dev>
In-Reply-To: <123682@nixpkgs.nixlore.dev>
References: <123682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123682#issuecomment-847975298
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> reflex is failing because of ghc-lib-parser: https://hydra.nixos.org/build/143458615

This is a stale build. I've encountered some builds which were killed for some reason (apparent from an appropriate message in the log which is missing an actual error in these cases). This happened to ghc-lib-parser which built after I restarted the build. Hydra doesn't automatically restart reverse dependencies, so such jobs need to be restarted manually.

I've tried tracking down some of these, but apparently not found all of them. We should probably check to avoid them missing from the binary cache.

Should've given you a heads up about this, but forgot, apologies.
