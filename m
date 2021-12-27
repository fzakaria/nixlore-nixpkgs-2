From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-direnv_in_the_nixos-21.11_channel_doesn=E2=80=99t_work_?= =?utf-8?q?with_flakes?=
Date: Mon, 27 Dec 2021 18:09:01 +0000
Message-ID: <147974.c1001684174@nixpkgs.nixlore.dev>
In-Reply-To: <147974@nixpkgs.nixlore.dev>
References: <147974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147974#issuecomment-1001684174
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using flakes for my configuration and I still exhibit the problem with these fixed inputs:
```nix
inputs = {
    home-manager.url = "github:nix-community/home-manager?ref=release-21.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nixpkgs.url = "github:NixOS/nixpkgs?ref=release-21.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixops-plugged.url = "github:lukebfox/nixops-plugged";
    flake-utils.url = "github:numtide/flake-utils";
    nur.url = "github:nix-community/NUR";
  };
```

```
Inputs:
├───flake-utils: github:numtide/flake-utils/74f7e4319258e287b0f9cb95426c9853b282730b
├───home-manager: github:nix-community/home-manager/697cc8c68ed6a606296efbbe9614c32537078756
│   └───nixpkgs follows input 'nixpkgs'
├───nixops-plugged: github:lukebfox/nixops-plugged/d063dfc2a1ab3d62529716626b64964592230077
│   ├───flake-compat: github:edolstra/flake-compat/99f1c2157fba4bfe6211a321fd0ee43199025dbf
│   ├───flake-utils: github:numtide/flake-utils/b543720b25df6ffdfcf9227afafc5b8c1fabfae8
│   ├───nixpkgs: github:nixos/nixpkgs/efee454783c5c14ae78687439077c1d3f0544d97
│   └───poetry2nix: github:nix-community/poetry2nix/a5d82ecb020e6c058c0a515520a4e22133278b92
│       ├───flake-utils: github:numtide/flake-utils/3982c9903e93927c2164caa727cd3f6a0e6d14cc
│       └───nixpkgs: github:NixOS/nixpkgs/04af07c659c6723a2259bb6bc00a47ec53330f20
├───nixpkgs: github:NixOS/nixpkgs/d887ac7aee92e8fc54dde9060d60d927afae9d69
├───nixpkgs-unstable: github:NixOS/nixpkgs/5c37ad87222cfc1ec36d6cd1364514a9efc2f7f2
└───nur: github:nix-community/NUR/353ba5a371a0ebed815366b083d24caff3bc1582
```

Is this expected? Or am I doing something wrong?
