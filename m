From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode Javascript Debugger EACCESS Issue
Date: Fri, 06 Aug 2021 18:49:12 +0000
Message-ID: <130590.c894452814@nixpkgs.nixlore.dev>
In-Reply-To: <130590@nixpkgs.nixlore.dev>
References: <130590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130590#issuecomment-894452814
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

accepted it.

i can enable the plugin now
```nix
{ lib, pkgs }:

let
  insiders = (pkgs.vscode.override { isInsiders = true;}).overrideAttrs (old: rec {
    sourceExecutableName = "code-insiders";
    src = pkgs.fetchurl {
      name = "VSCode_insiders.tar.gz";
      url = "https://code.visualstudio.com/sha/download?build=insider&os=linux-x64";
      sha256 = "sha256-RpB7Gg2nSAt+Ym3l91DRBIhATr9/QK3VB3jodNpyr6A=";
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

the pr status can be tracked with https://nixpk.gs/pr-tracker.html?pr=132788
