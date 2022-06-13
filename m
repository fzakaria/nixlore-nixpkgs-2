From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use `~/.xsession` unless some other session type is explicitly enabled in `configuration.nix`
Date: Mon, 13 Jun 2022 18:20:16 +0000
Message-ID: <177555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177555
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If `system.stateVersion` is `19.09` or newer, a system with just `services.xserver.enable = true;` and no window/desktop managers enabled fails to start a user session, even if they have a `~/.xsession` (provided by home-manager, for example). Furthermore, this change is only visible after a reboot. A relog is insufficient to show the new behavior.

This is particularly bad when converting from a nixos-installed session to a home-manager-installed one. You add the correct option to home-manager, remove the now-unneeded one from nixos, and relog, and everything seems to work. Until you reboot... and by then you've long since forgotten about all this.

The error message is also quite unhelpful (`Failed to start session`) and almost no logs contain any useful information. The only place ANYTHING shows up is `/var/log/lightdm/lightdm.log`, and it's not even completely clear what's going on there.

### Steps To Reproduce
Steps to reproduce the behavior:
1.
```
$ cat tempvm.nix
{ pkgs, ... }:

{
  services.xserver.enable = true;
  users.users.example = {
    isNormalUser = true;
    password = "";
  };
  systemd.tmpfiles.rules = [ "L /home/example/.xsession - - - - ${
    pkgs.writeShellScript "xsession" "${pkgs.xorg.xmessage}/bin/xmessage '~/.xsession ran successsfully!'"
  }" ];
  system.stateVersion = "22.05";
}
$ NIXOS_CONFIG="$PWD/tempvm.nix" nixos-rebuild build-vm --no-flake && result/bin/run-nixos-vm
```
2. Attempt to log in (empty password) at the greeter.

### Expected behavior
I see two main approaches to improving this situation:
1. We could add an assertion to nixos that causes the build to fail rather than generate a lightdm installation with no sessions, with an error message explaining, in particular, the recommended way to make use of `~/.xsession`.
2. We could automatically add a session when no other sessions are specified, which tries to do something sensible, and shows a meaningful error message as a last resort.

### Additional context
A friend ran into this problem due to a switch weeks prior from a nixos-based i3 install to a home-manager based one. Upon rebooting to upgrade to 22.05 he suddenly couldn't log in, resulting in a rather confusing debugging session with me over the phone.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177555
