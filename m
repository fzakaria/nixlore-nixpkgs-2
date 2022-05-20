From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc/ghcjs 8.6
Date: Fri, 20 May 2022 09:11:11 +0000
Message-ID: <172802.c1132667286@nixpkgs.nixlore.dev>
In-Reply-To: <172802@nixpkgs.nixlore.dev>
References: <172802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172802#issuecomment-1132667286
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think packaging GHCJS 8.6 would have the following prerequisites:

* buildable using (largely at least) Stackage LTS 19, downgrades are possible, but painful / a lot of manual effort
* should be buildable by Hydra, i.e. ghcjs 8.6 + core packages should be less than 3GB in size. This is not the case for ghcjs 8.10.7 which makes it painful to maintain because easy to fix regressions don't get caught until it breaks a downstream user's setup
