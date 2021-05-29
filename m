From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of `pinentry` with "curses" flavour fails with due to missing `cairo-xlib` package
Date: Sat, 29 May 2021 18:17:33 +0000
Message-ID: <124753.c850876528@nixpkgs.nixlore.dev>
In-Reply-To: <124753@nixpkgs.nixlore.dev>
References: <124753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124753#issuecomment-850876528
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce with this test-driver :
```nix
let
  nixpkgs = builtins.fetchTarball {
    url = "http://github.com/NixOS/nixpkgs/archive/05f3800b80f159ee5ef0eccd8e31a645e6723feb.tar.gz";
    sha256 = "0zx8xaa58ldvw1vw2gslnj0zldjvm2kryk3jdzv1j32m29v6302v";
  };
in
  import "${nixpkgs}/nixos/tests/make-test-python.nix" ({ pkgs, ...}: {
    system = "x86_64-linux";
    nodes.machine = { nodes, config, pkgs, ... }:
    {
      imports = [
        "${nixpkgs}/nixos/tests/common/user-account.nix"
        "${nixpkgs}/nixos/tests/common/x11.nix"
      ];
      programs.gnupg.agent = {
        enable = true;
        pinentryFlavor = "curses";
      };
    };
    testScript = ''
      start_all()
      machine.wait_for_x()
    '';
})
```
