From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode Javascript Debugger EACCESS Issue
Date: Thu, 05 Aug 2021 19:44:40 +0000
Message-ID: <130590.c893736995@nixpkgs.nixlore.dev>
In-Reply-To: <130590@nixpkgs.nixlore.dev>
References: <130590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130590#issuecomment-893736995
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can try it with

apply this patch to your nixpkgs clone with `git apply` https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/132788.patch

create a vscode.nix which contains
```nix
{ lib, pkgs }:

let
  insiders = (pkgs.vscode.override { isInsiders = true;}).overrideAttrs (old: rec {
    sourceExecutableName = "code-insiders";
    src = pkgs.fetchurl {
      name = "VSCode_insiders.tar.gz";
      url = "https://code.visualstudio.com/sha/download?build=insider&os=linux-x64";
      sha256 = "sha256-Jq0gTGMZs+SMWf9W1dTS0UHY9+a+LCEGIrMdpUnGzis=";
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
and whatever else you want

build with
```
nix-build -E "with import <nixpkgs> {}; callPackage ./vscode.nix {}"  -I nixpkgs=/path/to/nixpkgs
```
run with
`./result/bin/code-insiders`
