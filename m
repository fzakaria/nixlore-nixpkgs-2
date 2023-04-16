From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: allow overriding source with hadrian
Date: Sun, 16 Apr 2023 09:45:38 +0000
Message-ID: <226200.c1510236618@nixpkgs.nixlore.dev>
In-Reply-To: <226200@nixpkgs.nixlore.dev>
References: <226200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226200#issuecomment-1510236618
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose an alternative would be to pass `finalAttrs.src` and `finalAttrs.patches` to hadrian (and start using `finalAttrs`), but I'm not sure if that's better?

The big problem with hadrian is that it would be cleanest to have hadrian be an ordinary package in `bootPkgs`, but since `bootPkgs` can't know what GHC it'll build (in fact it can build multiple GHCs), this doesn't seem to be possible and we have this annoying inline `callPackage`. Maybe we should in the future have a per-compiler bootstrap package set that can be overridden. In any case, your solution seems more convenient for now.
