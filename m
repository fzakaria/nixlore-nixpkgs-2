From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"lib/trivial:_fix_'error:_cannot_decode_?= =?utf-8?q?virtual_path_'/nix/sto=E2=80=A6?=
Date: Tue, 22 Nov 2022 17:05:40 +0000
Message-ID: <202370.c1323991562@nixpkgs.nixlore.dev>
In-Reply-To: <202370@nixpkgs.nixlore.dev>
References: <202370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202370#issuecomment-1323991562
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The use of `toString <path>` is undesirable for performance reasons (it causes an unneeded copy of Nixpkgs to the Nix store) and will cause problems once [NixOS/nix#6530](https://github.com/NixOS/nix/pull/6530) is merged.

yep can't use a path nixpkgs input in a flake without getting `error: cannot decode virtual path '/nix/store/virtual0000000000000000000000005-source'` after reverting this commit
`  inputs.nixpkgs.url = "path:/home/artturin/nixgits/my-nixpkgs";`

>  I'm not sure whether the use of `nixpkgs` as a submodule should count as a blocker -
>  is that a use case that we actually support?

it's common with niv i think
this might happen with non-nixpkgs submodules too

i opted to revert it for now because https://github.com/NixOS/nix/pull/6530 is a nix PR while some peoples working systems can't rebuild now
