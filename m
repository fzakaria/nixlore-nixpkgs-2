From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.3 -> 253.5
Date: Tue, 30 May 2023 21:05:06 +0000
Message-ID: <229610.c1569101570@nixpkgs.nixlore.dev>
In-Reply-To: <229610@nixpkgs.nixlore.dev>
References: <229610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229610#issuecomment-1569101570
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius So consider this NixOS test:

```nix
with import ./. {};

nixosTest {
  name = "broken-uefi";

  nodes.machine = {
    virtualisation.useBootLoader = true;
    virtualisation.useEFIBoot = true;
    virtualisation.efi.OVMF = OVMF.overrideAttrs (old: {
      patches = old.patches or [] ++ [(fetchpatch {
        # branch: broken-fat-driver
        url = "https://github.com/ElvishJerricco/edk2/commit/d87a7513c6f2f2824203032ef27caeb84892ed7e.patch";
        hash = "sha256-H3EB9Vsc0drBHVX0ArKwtUT0wo4xS5llzVzJhxv8u08=";
      })];
    });
    systemd.package = systemd.overrideAttrs (old: {
      patches = old.patches or [] ++ [(fetchpatch {
        # Chunked reads
        url = "https://github.com/systemd/systemd/commit/3ed1d966f00b002ed822ca9de116252bd91fe6c3.patch";
        hash = "sha256-pwXrLTScqgnvfddlzUBZpwsoMrvRLcZPp6e4whMcyL4=";
      })];
    });
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
  };

  testScript = ''
    machine.wait_for_unit("multi-user.target")
  '';
}
```

The OVMF patch causes the bug. The systemd patch (from the merged PR) fixes it. As expected, if you run that test on this branch without the systemd patch, the test fails into the uefi shell and hangs. If you run it *with* the systemd patch, the test succeeds.

So I think if you want the bug fixed in this PR, we should pull in the patch.

(I also had to set `doCheck = false` on `libhwy` to get this branch to build, but I'm guessing that's unrelated)
