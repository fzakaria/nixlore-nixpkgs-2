From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: matrix-dimension
Date: Mon, 27 Sep 2021 12:59:06 +0000
Message-ID: <93095.c927849289@nixpkgs.nixlore.dev>
In-Reply-To: <93095@nixpkgs.nixlore.dev>
References: <93095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93095#issuecomment-927849289
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Have you had any success packaging the `sharp` library? According to [here](https://github.com/lovell/sharp/blob/master/lib/libvips.js#L93-L95) and [here](https://github.com/lovell/sharp/blob/master/package.json#L153), it seems to depend on libvips >= 8.11.3, which is present in the unstable branch. Sharp finds to find the library using pkg-config, and this seemed to work for me (on another project with this dependency), maybe you can adapt it:
```nix
{ pkgs ? import <nixpkgs> { inherit system; }
, system ? builtins.currentSystem
}:

let
  nodePackages = import ./default.nix {
    inherit pkgs system;
  };
in
nodePackages // {
  shell = nodePackages.shell.override {
    nativeBuildInputs = with pkgs; [ pkg-config ];
    buildInputs = with pkgs; [ vips ];
  };
}
```
The basic override file is taken from documentation pacien linked above.
