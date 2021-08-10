From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cutefish dektop
Date: Tue, 10 Aug 2021 21:47:15 +0000
Message-ID: <131282.c896335636@nixpkgs.nixlore.dev>
In-Reply-To: <131282@nixpkgs.nixlore.dev>
References: <131282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131282#issuecomment-896335636
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my first draft: https://github.com/mdevlamynck/nixpkgs/tree/cutefish.
Packages are under `pkgs.cutefish` (for example `pkgs.cutefish.calculator`).
You'll need to set `services.xserver.desktopManager.cutefish.enable = true;` in your configuration to test it.
It's still quite broken at the moment.

If you use flakes you can test with:
```
{
  inputs.cutefish.url = "github:mdevlamynck/nixpkgs/cutefish";

  outputs = { self, cutefish }: {
    nixosConfigurations.cutefish = cutefish.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [({ pkgs, ... }: {
        users.users.cutefish = {
          isNormalUser = true;
          initialHashedPassword = "$6$U30rr7Qn$I1BBvgsHb1sktmNNkNedJ1i2qsGShJ3h9aPCSOfsJNE5.NpcW6TjZVqT/V3kL1JrUN5buahbVj8d8veRsxIc2.";
        };
        services.xserver = {
          enable = true;
          displayManager.job.logToFile = true;
          displayManager.sddm.enable = true;
          desktopManager.cutefish.enable = true;
        };
      })];
    };
  };
}
```
and run `nixos-rebuild build-vm --flake .#cutefish` and then `./result/bin/run-nixos-vm`.
User `cutefish` with an empty password.
