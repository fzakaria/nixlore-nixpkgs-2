From: "dustinlacewell" <dustinlacewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode Javascript Debugger EACCESS Issue
Date: Wed, 04 Aug 2021 23:32:34 +0000
Message-ID: <130590.c893043651@nixpkgs.nixlore.dev>
In-Reply-To: <130590@nixpkgs.nixlore.dev>
References: <130590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130590#issuecomment-893043651
X-GitHub-Login: dustinlacewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was apparently fixed upstream, but I am having trouble testing it. https://github.com/microsoft/vscode-js-debug/issues/1057#issuecomment-892225358

They say that we need to use the Insider's version. This is as close as I've been able to manage:

```nix
  insiders = (pkgs.vscode.override { isInsiders = true; }).overrideAttrs(old: rec {
    src = pkgs.fetchurl {
      name = "VSCode_insiders.tar.gz";
      url = "https://code.visualstudio.com/sha/download?build=insider&os=linux-x64";
      sha256 = "18a75wh1h6b8nx47w4f5frif9nq1cnv5h14rvh6bjpiivq2z42jg";
    };
  });

  code = (pkgs.vscode-with-extensions.override {
    vscode = insiders;
    vscodeExtensions = extensions;
  });
```

But I run into the error:

```
building '/nix/store/c3hb0lahrhgvsass0fdvhjgrxm93myaw-vscode-1.58.2.drv'...
unpacking sources
unpacking source archive /nix/store/dbxyczlk5wlmag8lcx9id1h167s6sd9x-VSCode_insiders.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1628066485 of file VSCode-linux-x64/resources/app/node_modules.asar
patching sources
glibPreInstallPhase
installing
sed: can't read /nix/store/zfgrqshq6579a20knn2dbch7d8izcpxv-vscode-1.58.2/bin/code-insiders: No such file or directory
builder for '/nix/store/c3hb0lahrhgvsass0fdvhjgrxm93myaw-vscode-1.58.2.drv' failed with exit code 2
```

Which is strange because the archive does contain that file.
