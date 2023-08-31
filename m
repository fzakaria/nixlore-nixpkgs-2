From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Thu, 31 Aug 2023 17:24:32 +0000
Message-ID: <252244.c1701454930@nixpkgs.nixlore.dev>
In-Reply-To: <252244@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#issuecomment-1701454930
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken `emacsWithPackages`:

```
% nix-instantiate -E 'with import ./. {}; (emacsPackagesFor emacs).emacsWithPackages (epkgs: [])'
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'emacs-with-packages-28.2'
         whose name attribute is located at /home/qyliss/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'deps' of derivation 'emacs-with-packages-28.2'

         at /home/qyliss/src/nixpkgs/pkgs/build-support/emacs/wrapper.nix:60:5:

           59|     # one path to the load lists
           60|     deps = runCommand "emacs-packages-deps"
             |     ^
           61|       ({

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'LIBRARY_PATH' missing

       at /home/qyliss/src/nixpkgs/pkgs/build-support/emacs/wrapper.nix:64:53:

           63|         nativeBuildInputs = lib.optional withNativeCompilation gcc;
           64|       } // lib.optionalAttrs withNativeCompilation {
             |                                                     ^
           65|         inherit (emacs) LIBRARY_PATH;
```
