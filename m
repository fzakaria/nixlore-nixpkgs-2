From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gcc / qemu on riscv64-embedded
Date: Mon, 15 Mar 2021 22:06:10 +0000
Message-ID: <115799.c799786178@nixpkgs.nixlore.dev>
In-Reply-To: <115799@nixpkgs.nixlore.dev>
References: <115799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115799#issuecomment-799786178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it work by switching out the `bash` implementation in an overlay:
```nix
let
  pkgs = import <nixpkgs> {
    crossSystem = (import <nixpkgs/lib>).systems.examples.riscv64-embedded;
    overlays = [ (self: super: {
        bash = super.bash_5;

        gdb = super.gdb.overrideAttrs(old: {
          pythonSupport = false;
        });

        qemu = super.qemu.overrideAttrs(old: { 
          gtkSupport = false;
          seccompSupport = false;
          numaSupport = false;
          pulseSupport = false;
          sdlSupport = false;
          vncSupport = false;
          smartcardSupport = false;
          tpmSupport = false;
          spiceSupport = false;
          usbredirSupport = false;
          xenSupport = false;
          cephSupport = false;
          openGLSupport = false;
          virglSupport = false;
          smbdSupport = false;
        });
      })
    ];
  };

  clangShell = pkgs.mkShell.override {
    stdenv = pkgs.clangStdenv;
  };

  shell = { qemu, gdb, dtc }: clangShell {
    nativeBuildInputs = [ gdb dtc ];
  };

in pkgs.callPackage shell {}
```
