From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Fix vscode-with-extensions with #70486
Date: Tue, 10 Aug 2021 18:49:40 +0000
Message-ID: <133407.c896231408@nixpkgs.nixlore.dev>
In-Reply-To: <133407@nixpkgs.nixlore.dev>
References: <133407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133407#issuecomment-896231408
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with
```nix
{ lib, pkgs }:

let
  insiders = (pkgs.vscode.override { isInsiders = true;}).overrideAttrs (old: rec {
    sourceExecutableName = "code-insiders";
    src = pkgs.fetchurl {
      name = "VSCode_insiders.tar.gz";
      url = "https://code.visualstudio.com/sha/download?build=insider&os=linux-x64";
      sha256 = "sha256-38UBKJWqvtlzpbTVL1NBGrUzXYlAVF/259mjt/QE5MY=";
    };
  });


  extensions = pkgs.vscode-utils.extensionsFromVscodeMarketplace ([
    {
      name = "js-debug-nightly";
      publisher = "ms-vscode";
      version = "2021.8.417";
      sha256 = "sha256-HaJbAFFiKWugzFiNMILYzPxQtI4gHafJy9N3IV9pCPA=";
    }
  ]);

in {

  code = (pkgs.vscode-with-extensions.override {
    vscode = insiders;
    vscodeExtensions = extensions;
  });

  }
```
`nix-build -E "with import <nixpkgs> {}; callPackage ./default.nix {}"  -I nixpkgs=$HOME/nixgits/nixpkgs1`

i dont have a mac and i barely know what the original pr was about :slightly_smiling_face:
