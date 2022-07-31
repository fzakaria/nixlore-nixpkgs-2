From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Sun, 31 Jul 2022 11:43:24 +0000
Message-ID: <183072.c1200407921@nixpkgs.nixlore.dev>
In-Reply-To: <183072@nixpkgs.nixlore.dev>
References: <183072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183072#issuecomment-1200407921
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Won't ofborg CI also fail loudly for any PR that creates a collision?

Yep, [it does](https://gist.github.com/afe37bb32d081adbc0bb0b740528cbbe):

```
ofborg-eval — Complete, with errors
ofborg-eval-nixpkgs-unstable-jobset — nix-instantiate --arg nixpkgs { outPath=./.; revCount=999999; shortRev="b9909c1"; rev="b9909c13cfbe570edbe6990a64eded07d84bad7e"; } ./pkgs/t

error: attribute collision: stdenvBootstrapTools

       … while evaluating anonymous lambda

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/lib/attrsets.nix:630:14:

          629|     x // (mapAttrs
          630|       (name: val:
             |              ^
          631|         if hasAttr name x
```
