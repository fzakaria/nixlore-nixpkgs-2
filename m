From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Thu, 02 Dec 2021 18:59:16 +0000
Message-ID: <147077.c984909819@nixpkgs.nixlore.dev>
In-Reply-To: <147077@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#issuecomment-984909819
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Version 2 of this implementation (now in https://github.com/Infinisil/nixpkgs/tree/updateAttrPaths-v2) was very complex, but used way less memory than version 1, which was based on `lib.groupBy`. Unfortunately, despite implementing builtin lexical list comparison in Nix with https://github.com/NixOS/nix/pull/5631, version 2 was still a bit slower time-wise.

Considering that we need to change Nix to have better performance anyways, I revisited version 1 and noticed that if we had a `builtins.groupBy` it might turn out to work really well, so I made https://github.com/NixOS/nix/pull/5715 which does that. Turns out that indeed makes version 1 perform much better, both time-wise and memory-wise!

Here is a plot that shows the CPU time for each of these versions (sample size 100):
![plot](https://user-images.githubusercontent.com/20525370/144485000-fd55822f-6dfc-4110-b3f6-e7feb6b12ae9.png)

And here's a full comparison:
| | v1-lib | v2 | v1-builtin |
| -- | -- | -- | -- |
| CPU time mean | 0.163s | 0.204s | 0.092s |
| Memory | 343.5MB | 97.3MB | 59.4MB |
| Nixpkgs commit | https://github.com/NixOS/nixpkgs/pull/147077/commits/ae4996c0d8b3a81dd8743efce79586f101fdd7cb | https://github.com/Infinisil/nixpkgs/commit/462a63a561296748cbda2ac6b202519d22c3a856 | https://github.com/NixOS/nixpkgs/pull/147077/commits/ae4996c0d8b3a81dd8743efce79586f101fdd7cb |
| Nix commit | https://github.com/nixos/nix/commit/2ff71b021379a2c9bbdcb789a93cdc585b3520ca | https://github.com/nixos/nix/commit/2ff71b021379a2c9bbdcb789a93cdc585b3520ca | https://github.com/NixOS/nix/pull/5715/commits/69d1518512f0a721c6a807613d9306bf35118e13 |

This was tested by evaluating the following file with `NIX_SHOW_STATS=1 nix-instantiate --eval file.nix`:
```nix
let
  lib = import ./lib;

  basicSet = n: builtins.listToAttrs (map (i: lib.nameValuePair (toString i) i) (lib.range 0 n));

  gen = n: if n == 0 then 0 else {
    l = gen (n - 1);
    r = gen (n - 1);
  };

  m = 12;

  input = gen m;

  genUpdates = n: if n == 0 then []
  else
    [{
      path = [];
      update = old: if builtins.isAttrs old then old // { changed = true; } else old + 1;
    }] ++
    map (u: u // { path = ["l"] ++ u.path; }) (genUpdates (n - 1)) ++
    map (u: u // { path = ["r"] ++ u.path; }) (genUpdates (n - 1));

  updates = genUpdates (m + 1);
  result = lib.attrsets.updateManyAttrPaths updates input;
in builtins.deepSeq result null
```
