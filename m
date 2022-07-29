From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemctl --user` is broken in tests
Date: Fri, 29 Jul 2022 12:04:53 +0000
Message-ID: <183629.c1199199086@nixpkgs.nixlore.dev>
In-Reply-To: <183629@nixpkgs.nixlore.dev>
References: <183629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183629#issuecomment-1199199086
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess:

For `systemctl --user` to work, DBUS must be running for that user. But there's nothing in the NixOS config that would result in it running for the user `repro`.

According to https://serverfault.com/questions/936985/cannot-use-systemctl-user-due-to-failed-to-get-d-bus-connection-permission/1047069#1047069 there are 3 things that commonly start DBUS for a user:

1. graphical session
2. login on terminal (username and password)
3. ssh

So I think one way to address the issue could be to start a graphical session, as is done in this KDE test:

https://github.com/NixOS/nixpkgs/blob/dfda4ec196a5b882c1e7d962d8d635a8379766aa/nixos/tests/plasma5-systemd-start.nix#L38

In the GNOME test https://github.com/NixOS/nixpkgs/blob/dfda4ec196a5b882c1e7d962d8d635a8379766aa/nixos/tests/gnome.nix#L55 `DBUS_SESSION_BUS_ADDRESS` is set directly, which may also be relevant; but I think the key thing here, too, is that a graphical session is running.

You may try to find another way to start DBUS for the user `repro` without a graphical session, which would be lighter-weight.

---

The following works for me, copying the code from `plasma5-systemd-start.nix` and putting the `DBUS_SESSION_BUS_ADDRESS` in:
```nix
let
  nixpkgs = <nixpkgs>;
  pkgs = import nixpkgs { };
  homeManagerModule = pkgs.home-manager.src + "/nixos/default.nix";
in
pkgs.nixosTest ({ lib, ... }: {
  name = "repro";
  nodes.machine = {
    imports = [
      homeManagerModule
    ];
    services.xserver = {
      enable = true;
      displayManager.sddm.enable = true;
      displayManager.defaultSession = "plasma";
      desktopManager.plasma5.enable = true;
      desktopManager.plasma5.runUsingSystemd = true;
      displayManager.autoLogin = {
        enable = true;
        user = "repro";
      };
    };
    users.users.repro = {
      isNormalUser = true;
      uid = 1000;
    };
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.repro = {
        systemd.user = {
          startServices = true;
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
  };
  testScript = { nodes, ... }:
    let
      user = nodes.machine.config.users.users.repro;
      uid = toString user.uid;
    in
      builtins.trace uid ''
        machine.start()
        machine.wait_for_unit("multi-user.target")

        with subtest("Wait for login"):
            start_all()
            machine.wait_for_file("${user.home}/.Xauthority")
            machine.succeed("xauth merge ${user.home}/.Xauthority")

        with subtest("Check plasmashell started"):
            machine.wait_until_succeeds("pgrep plasmashell")
            machine.wait_for_window("^Desktop ")

        machine.succeed("sudo -u repro DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/${uid}/bus systemctl --user start repro.service --wait")
      '';
})
```
