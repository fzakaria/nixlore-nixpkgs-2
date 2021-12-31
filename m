From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.postLinkSignHook: fix reference to codesign_allocate
Date: Fri, 31 Dec 2021 16:54:31 +0000
Message-ID: <150074.c1003417246@nixpkgs.nixlore.dev>
In-Reply-To: <150074@nixpkgs.nixlore.dev>
References: <150074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150074#issuecomment-1003417246
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://user-images.githubusercontent.com/26231126/147833112-d629bed3-2c3c-497e-9c6f-85606b014cb8.png)

Got this while running `nixpkgs-review`, not sure what to do.

```
error: cannot coerce null to a string

       at /nix/store/i216g4xbzdf3sglffq28zas4kllfbr9b-nixpkgs-review-2.6.4/lib/python3.9/site-packages/nixpkgs_review/nix/evalAttrs.nix:12:35:

           11|     pkg = lib.attrByPath attrPath null pkgs;
           12|     maybePath = builtins.tryEval "${pkg}";
             |                                   ^
           13|   in rec {
nix --experimental-features nix-command --system aarch64-darwin eval --json --impure --expr (import /nix/store/i216g4xbzdf3sglffq28zas4kllfbr9b-nixpkgs-review-2.6.4/lib/python3.9/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = true; attr-json = /var/folders/np/f2vk_vjj4257l5xsg39fs2t00000gn/T/tmpke49_t33; }) failed to run, /var/folders/np/f2vk_vjj4257l5xsg39fs2t00000gn/T/tmpke49_t33 was stored inspection
https://github.com/NixOS/nixpkgs/pull/150074 failed to build
$ git worktree prune
```
