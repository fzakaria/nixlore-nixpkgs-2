From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacs29-macport
Date: Wed, 06 Sep 2023 09:24:53 +0000
Message-ID: <253502.c1707986984@nixpkgs.nixlore.dev>
In-Reply-To: <253502@nixpkgs.nixlore.dev>
References: <253502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253502#issuecomment-1707986984
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `git bisect run sh -c 'nix-build -A emacs28-macport && fd . result/Applications/Emacs.app |rg Info.plist` between the `HEAD` and ae4e2e8676af606cb5c38f9f51e21f6053e41f10 yields this as the breaking commit:
```
running 'sh' '-c' 'nix-build -A emacs28-macport && fd . result/Applications/Emacs.app |rg Info.plist'
/nix/store/jkdbjl02k2k45gp4kkqjg3cgvalrbkrp-emacs-mac-macport-28.2
f607a7851619a6efda5f7c57f0345018a3ea403c is the first bad commit
commit f607a7851619a6efda5f7c57f0345018a3ea403c
Author: Andrew Pan <a@tny.town>
Date:   Tue Aug 29 12:52:53 2023 -0500

    emacs-macport: build on LLVM 14

    - Build on `apple_sdk_11_0` to support `aarch64-darwin`
    - Add frameworks required for building on newer SDKs
      - `Accelerate`, `UniformTypeIdentifiers`
    - Include header to work around `CF_NOESCAPE` issue circa LLVM 7.0

 pkgs/applications/editors/emacs/default.nix        |  6 ++---
 pkgs/applications/editors/emacs/generic.nix        | 13 +++++++--
 .../editors/emacs/macport_noescape_noop.h          | 31 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix                    |  2 +-
 4 files changed, 46 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/macport_noescape_noop.h
bisect found first bad commit
```
