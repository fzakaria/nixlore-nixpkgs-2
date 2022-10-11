From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.callCabal2nix: allow setting source filter
Date: Tue, 11 Oct 2022 13:39:42 +0000
Message-ID: <195285.c1274702921@nixpkgs.nixlore.dev>
In-Reply-To: <195285@nixpkgs.nixlore.dev>
References: <195285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195285#issuecomment-1274702921
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the reasoning to introduce another special argument in `callCabal2nixWithOptions'` so that it has to know about source filtering? The increase in convenience, as we just include the cabal/hpack files by default?

From what I can tell this doesn't make anything possible that wasn't before you can do e.g.

```nix

let
  x = callCabal2nixWithOptions "foo" (lib.cleanSourceWith { src = mySrc; filter = myFilter; }) "" {};
  y = callCabal2nixWithOptions "foo" (builtins.path { path = mySrc; filter = myFilter; }) "" {};
  # etc.
in
null
```
