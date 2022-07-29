From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemctl --user` is broken in tests
Date: Fri, 29 Jul 2022 12:51:13 +0000
Message-ID: <183629.c1199247594@nixpkgs.nixlore.dev>
In-Reply-To: <183629@nixpkgs.nixlore.dev>
References: <183629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183629#issuecomment-1199247594
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I figured it out, here is the result with a bunch of comments:
``` nix
let
  nixpkgs = <nixpkgs>;
  pkgs = import nixpkgs { };
  homeManagerModule = pkgs.home-manager.src + "/nixos/default.nix";
in
pkgs.nixosTest
{
  name = "repro";
  nodes.machine =
    ({ lib, config, ... }: {
      imports = [
        homeManagerModule
      ];
      users.users.repro = {
        isNormalUser = true;
      };
      # We must enable lingering so that the Systemd User D-Bus is enabled.
      # We also cannot do this with loginctl enable-linger because it needs to happen before systemd is loaded.
      # It would be nice if there were a nixos option for this.
      # See https://github.com/NixOS/nixpkgs/issues/3702
      system.activationScripts = {
        enableLingering = ''
          # remove all existing lingering users
          rm -rf /var/lib/systemd/linger
          mkdir -p /var/lib/systemd/linger
          # enable for the subset of declared users
          touch /var/lib/systemd/linger/repro
        '';
      };
      home-manager = {
        users.repro = {
          # We must enable xdg so that the ~/.config directory exist
          # Because the systemd user services are stored in .config/systemd/user
          # and home manager will fail to put them there otherwise.
          xdg.enable = true;
          systemd.user = {
            services = {
              "repro" = {
                Service = {
                  ExecStart = "/run/current-system/sw/bin/true";
                  Type = "oneshot";
                };
              };
            };
          };
        };
      };
    });
  testScript = ''
    machine.start()
    machine.wait_for_unit("multi-user.target")

    (c, out) = machine.systemctl("start repro.service --wait", user="repro")
    print(out)
    assert c == 0
  '';
}
```
So we need to:

1. Enable lingering so that the Systemd User D-Bus is running when we run the start command.
2. Enable xdg so that home manager has a place to put the unit files
