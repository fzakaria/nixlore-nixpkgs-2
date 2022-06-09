From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.vadimcn.vscode-lldb fails to build
Date: Thu, 09 Jun 2022 14:41:51 +0000
Message-ID: <176697.c1151210430@nixpkgs.nixlore.dev>
In-Reply-To: <176697@nixpkgs.nixlore.dev>
References: <176697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176697#issuecomment-1151210430
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're not using channels either, and I'm not sure that commit from `nix-info` is relevant. Also you could've just run `nix build github:nixos/nixpkgs/b62ada4#vscode-extensions.vadimcn.vscode-lldb` to the same effect.

The current version tracked in the `nixos-unstable` branch does indeed fail to build:
```
$ nix build github:nixos/nixpkgs/nixos-unstable#vscode-extensions.vadimcn.vscode-lldb
error: builder for '/nix/store/a746c14glm4701qyfw9qmhf6f3kw76x6-vscode-extension-vadimcn-vscode-lldb-1.6.10.drv' failed with exit code 2;
       last 10 log lines:
       > -- Build files have been written to: /build/source/build
       > cmake: enabled parallel building
       > building
       > build flags: -j16 -l16 SHELL=/nix/store/zwjm0gln1vk7x1akpyz0yxjsd1yc46gi-bash-5.1-p16/bin/bash vsix_bootstrap
       > [ 14%] Generating extension.js
       >
       > make[3]: *** [CMakeFiles/extension.dir/build.make:87: extension.js] Error 243
       > make[2]: *** [CMakeFiles/Makefile2:176: CMakeFiles/extension.dir/all] Error 2
       > make[1]: *** [CMakeFiles/Makefile2:264: CMakeFiles/vsix_bootstrap.dir/rule] Error 2
       > make: *** [Makefile:231: vsix_bootstrap] Error 2
       For full logs, run 'nix log /nix/store/a746c14glm4701qyfw9qmhf6f3kw76x6-vscode-extension-vadimcn-vscode-lldb-1.6.10.drv'.
$ nix flake metadata github:nixos/nixpkgs/nixos-unstable
Resolved URL:  github:nixos/nixpkgs/nixos-unstable
Locked URL:    github:nixos/nixpkgs/e0169d7a9d324afebf5679551407756c77af8930
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/5g0bnn21bqpd241da9yyivjkcfy0ra1w-source
Revision:      e0169d7a9d324afebf5679551407756c77af8930
Last modified: 2022-06-08 06:03:01
Inputs:
```
