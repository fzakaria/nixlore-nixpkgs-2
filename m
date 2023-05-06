From: "noctuid" <noctuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.jinx: build .so file
Date: Sat, 06 May 2023 17:13:41 +0000
Message-ID: <224238.c1537184570@nixpkgs.nixlore.dev>
In-Reply-To: <224238@nixpkgs.nixlore.dev>
References: <224238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224238#issuecomment-1537184570
X-GitHub-Login: noctuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get it to install at all.  I'm using home manager (on Arch not NixOS) to install emacs-overlay's emacsGit (with some slight modifications in attributes/configure flags).  If I add `emacs.pkgs.jinx` to the packages or `((emacsPackagesFor emacsNoctuid).emacsWithPackages (epkgs: [ epkgs.jinx ]))` I get an error:

```
error:
       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/ycwxxfi2yv4nd8y66bxdc8pww9mhjwgj-source/pkgs/stdenv/generic/make-derivation.nix:302:7

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'

         at /nix/store/ycwxxfi2yv4nd8y66bxdc8pww9mhjwgj-source/pkgs/build-support/trivial-builders.nix:87:14:

           86|       enableParallelBuilding = true;
           87|       inherit buildCommand name;
             |              ^
           88|       passAsFile = [ "buildCommand" ]

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'jinx' missing

       at /nix/store/ycwxxfi2yv4nd8y66bxdc8pww9mhjwgj-source/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix:109:14:

          108|
          109|       jinx = super.jinx.overrideAttrs (old: let
             |              ^
          110|         libExt = pkgs.stdenv.targetPlatform.extensions.sharedLibrary;
       Did you mean one of lin or tiny?
```

Any idea what I am doing wrong?
