From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Fri, 28 May 2021 12:39:36 +0000
Message-ID: <113957.c850389823@nixpkgs.nixlore.dev>
In-Reply-To: <113957@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#issuecomment-850389823
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR enables many Gnome services by default without setting any gnome related option:
```
services.xserver.desktopManager.gnome.flashback.enableMetacity = mkOption {
  default = true;
}
->
flashbackEnabled = cfg.flashback.enableMetacity || length cfg.flashback.customSessions > 0;
->
mkIf (cfg.enable || flashbackEnabled) {
      services.gnome.core-os-services.enable = true;
      services.gnome.core-shell.enable = true;
      services.gnome.core-utilities.enable = mkDefault true;
}
```
I noticed this because it breaks any configuration with `networking.wireless.enable = true`:
```shell
nix-instantiate ./nixos --arg configuration '{
  fileSystems."/".fsType = "tmpfs";
  boot.loader.grub.device = "/dev/null";
  networking.wireless.enable = true;
}'

error:
       Failed assertions:
       - You can not use networking.networkmanager with networking.wireless.
       Except if you mark some interfaces as <literal>unmanaged</literal> by NetworkManager.
```
