From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gramps broken image
Date: Sat, 29 May 2021 16:15:25 +0000
Message-ID: <124700.c850858520@nixpkgs.nixlore.dev>
In-Reply-To: <124700@nixpkgs.nixlore.dev>
References: <124700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124700#issuecomment-850858520
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried reproducing with this but gramps works :
Test driver code :
```nix
let
  nixpkgs = builtins.fetchTarball {
    url = "http://github.com/NixOS/nixpkgs/archive/ea7d4aa9b8225abd6147339f0d56675d6f1f0fd1.tar.gz";
    sha256 = "11bwgyglag40w2y50nq2gg4697ymdjprkgip75kb3hjrvvwpma53";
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
      environment.systemPackages = with pkgs; [
        gramps
      ];
    };
    enableOCR = true;
    testScript = ''
      start_all()
      machine.wait_for_x()
      machine.succeed("gramps & 1>&2")
      machine.wait_for_text("Gramps")
      machine.screenshot("screen1")
    '';
})
```
