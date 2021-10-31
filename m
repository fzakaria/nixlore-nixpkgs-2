From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error blocking nixos-unstable
Date: Sun, 31 Oct 2021 14:26:25 +0000
Message-ID: <143937.c955710548@nixpkgs.nixlore.dev>
In-Reply-To: <143937@nixpkgs.nixlore.dev>
References: <143937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143937#issuecomment-955710548
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/ghostunnel.nix#L1 starts with

```{ pkgs, ... }: import ./make-test-python.nix {```

while every other test in this directory starts with something like 

```import ./make-test-python.nix ({ pkgs, ... }: {```

Perhaps something in #140792 caused this difference to break things? That's the only thing in [the bisected range](https://github.com/NixOS/nixpkgs/compare/398a73ac980f2e89981d8d704d7e800bb7a9bfaf...19e71dfa871977759b6a3eff7479e4a07e77038b) that looks relevant. (Edit: To be more precise, `lib/testing-python.nix:makeTest` [was changed in this range](https://github.com/NixOS/nixpkgs/commit/329a4461a7a1898b3aad13968a232a054422c4fb#diff-5a29ec6213b49ef913e30a98f2813c297d5c4bc87a0a02797f795e759af24b6cL195). This function is called in `make-test-python.nix`, which is called by `ghostunnel.nix`.)

cc @roberth who is the `ghostunnel` test maintainer. 

I looked at `ghostunnel.nix` after running `hydra-eval-jobs -I . nixos/release-combined.nix --verbose` locally because it's the test that's evaluated immediately before the error I mentioned in https://github.com/NixOS/nixpkgs/issues/143937#issuecomment-955673643.
