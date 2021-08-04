From: "zzantares" <zzantares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unbreak beam-core by means of doJailbreak
Date: Wed, 04 Aug 2021 19:39:34 +0000
Message-ID: <132692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132692
X-GitHub-Login: zzantares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`beam-core` is currently marked as broken because it wants `dlist < 0.9` but works fine with `dlist-1.0`, this has been [reported upstream](https://github.com/haskell-beam/beam/issues/581).

###### Things done

Now package builds fine.
```
nix-build --no-out-link -A haskellPackages.beam-core --arg config '{ allowBroken = true; }'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132692
base-commit: dccf6954486d56552ce005162a8c709dd25b3643
