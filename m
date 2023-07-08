From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/display-managers: don't touch graphical-session.target in xsession-wrapper
Date: Sat, 08 Jul 2023 14:50:41 +0000
Message-ID: <233981.c1627368182@nixpkgs.nixlore.dev>
In-Reply-To: <233981@nixpkgs.nixlore.dev>
References: <233981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233981#issuecomment-1627368182
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like for GNOME-based DEs, `gnome-session.target` has `BindsTo=graphical-session.target`.

Tested GNOME Shell and the `graphical-session.target` is properly started there:
```ShellSession
$ systemctl status --user graphical-session.target
● graphical-session.target - Current graphical user session
     Loaded: loaded (/etc/systemd/user/graphical-session.target; static)
     Active: active since Sat 2023-07-08 14:25:58 UTC; 25s ago
       Docs: man:systemd.special(7)

Jul 08 14:25:58 nixos systemd[1340]: Reached target Current graphical user session.
```
However, in GNOME Flashback (`XDG_CURRENT_DESKTOP=GNOME-Flashback:GNOME`), it does not appear to be the case:
```ShellSession
$ systemctl status --user graphical-session.target
○ graphical-session.target - Current graphical user session
     Loaded: loaded (/etc/systemd/user/graphical-session.target; static)
     Active: inactive (dead)
       Docs: man:systemd.special(7)
```
cc @chpatrick

VM configuration
```nix
{ pkgs, lib, config, ... }:
{
  environment.systemPackages = with pkgs; [
    gdb
  ];

  environment.enableDebugInfo = true;

  services.xserver = {
    enable = true;

    displayManager.defaultSession = "gnome-flashback-metacity";
    displayManager.gdm = {
      enable = true;
    };
    desktopManager.gnome = {
      flashback.enableMetacity = true;
    };
  };

  services.openssh.enable = true;

  systemd.coredump.extraConfig = ''
    Storage=external
  '';

  users.extraUsers.jtojnar = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "";
    openssh.authorizedKeys.keys = [ "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDYbOlZydfRRCGCT08wdtPcpfSrgxMc6weDx3NcWrnMpVgxnMs3HozzkaS/hbcZUocn7XbCOyaxEd1O8Fuaw4JXpUBcMetpPXkQC+bZHQ3YsZZyzVgCXFPRF88QQj0nR7YVE1AeAifjk3TCODstTxit868V1639/TVIi5y5fC0/VbYG2Lt4AadNH67bRv8YiO3iTsHQoZPKD1nxA7yANHCuw38bGTHRhsxeVD+72ThbsYSZeA9dBrzACpEdnwyXclaoyIOnKdN224tu4+4ytgH/vH/uoUfL8SmzzIDvwZ4Ba2yHhZHs5iwsVjTvLe7jjE6I1u8qY7X8ofnanfNcsmz/ jtojnar@kaiser" ];
  };

  imports = [ <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix> ];
  virtualisation.memorySize = 3 * 2048;
  virtualisation.diskSize = 28048;
  virtualisation.qemu.options = [ "-device intel-hda" "-device hda-duplex" ];
  virtualisation.forwardPorts = [
    # forward local port 2222 -> 22, to ssh into the VM
    { from = "host"; host.port = 2222; guest.port = 22; }
  ];

  systemd.user.services.test-g-s-t = {
    description = "test-g-s-t";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    serviceConfig.ExecStart = "${pkgs.bash}/bin/sh -c 'while true; do echo running in graphical-session; sleep 5; done'";
  };
}
```
I would also expect it to work in Pantheon if I add it to the list but it does not appear to.
```patch
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -40,7 +40,7 @@ let
         IFS=:
         for i in $XDG_CURRENT_DESKTOP; do
           case $i in
-            KDE|GNOME|X-NIXOS-SYSTEMD-AWARE) echo "1"; exit; ;;
+            KDE|GNOME|Pantheon|X-NIXOS-SYSTEMD-AWARE) echo "1"; exit; ;;
             *) ;;
           esac
         done
```
