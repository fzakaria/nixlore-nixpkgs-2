From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with wireshark package
Date: Thu, 04 May 2023 12:28:07 +0000
Message-ID: <227512.c1534686509@nixpkgs.nixlore.dev>
In-Reply-To: <227512@nixpkgs.nixlore.dev>
References: <227512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227512#issuecomment-1534686509
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem with dark theme (adwaita-dark). Looks like there is only one option in qt

![Screenshot from 2023-05-04 14-20-52](https://user-images.githubusercontent.com/23100970/236202391-6a1549cf-3f29-422d-ab74-250544514b97.png)

Errors:
```
error: The option `environment.variables.QT_STYLE_OVERRIDE' has conflicting definition values:
       - In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/config/shells-environment.nix': "Adwaita-Dark"
       - In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/config/qt.nix': "adwaita"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
(use '--show-trace' to show detailed location information)
[kamil@nixos:~] sudo vim /etc/nixos/configuration.nix 
[kamil@nixos:~] sudo nixos-rebuild switch
building Nix...
building the system configuration...
error: The option `environment.variables.QT_STYLE_OVERRIDE' has conflicting definition values:
       - In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/config/shells-environment.nix': "adwaita-dark"
       - In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/config/qt.nix': "adwaita"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
(use '--show-trace' to show detailed location information)
[kamil@nixos:~] grep QT /etc/nixos/configuration.nix 
     QT_STYLE_OVERRIDE = "adwaita-dark";
```

Workaround but wireshark should be run by terminal
```
  environment.shellAliases = {
    "wireshark" = "QT_STYLE_OVERRIDE=Adwaita-Dark wireshark";
```
![Screenshot from 2023-05-04 14-27-39](https://user-images.githubusercontent.com/23100970/236203903-60bc0c4c-1109-4a6a-91db-52797a4da0d5.png)
