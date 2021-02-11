From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 0.8.28 -> 0.8.28-1
Date: Thu, 11 Feb 2021 22:40:48 +0000
Message-ID: <112821.c777840588@nixpkgs.nixlore.dev>
In-Reply-To: <112821@nixpkgs.nixlore.dev>
References: <112821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112821#issuecomment-777840588
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112821` at 50ada382 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- polkadot <https://gist.github.com/fe7894da61c97581a5ff3d181eaeb538>

  2 suggestions:

- warning: attribute-typo <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md>

A likely typo in `PROTOC` argument was found, did you mean `src`?

Near pkgs/applications/blockchains/polkadot/default.nix:24:3:
```
   |
24 |   PROTOC = "${protobuf}/bin/protoc";
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/blockchains/polkadot/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```
