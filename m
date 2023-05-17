From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Add mkPostMerge
Date: Wed, 17 May 2023 14:29:55 +0000
Message-ID: <157070.c1551510881@nixpkgs.nixlore.dev>
In-Reply-To: <157070@nixpkgs.nixlore.dev>
References: <157070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157070#issuecomment-1551510881
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does keep popping up and I'm still ambivalent about `mkPostMerge`.
If we do end up accepting this feature, we'll probably want to sort them by `mkOrder` order and handle `mkOverride` as well.
```nix
lib.mkMerge [
  (mkPostMerge (mkAfter (x: x + 1)))
  (mkPostMerge (x: x * 100))
  3
]
# => 301 
```

As with anything that supports `mkOrder`, we should check that the definitions are not susceptible to `imports` ordering. (Like we don't for lists, overlays, etc, all of which may be ordered reproducibly but arbitrarily, and unpredictably under superficial changes in configuration; a whole other can of worms)
