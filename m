From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Thu, 10 Jun 2021 00:26:56 +0000
Message-ID: <126289.c858189675@nixpkgs.nixlore.dev>
In-Reply-To: <126289@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#issuecomment-858189675
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured a trick to simplify the testing: instead of checking the permissions
of the actual binaries, which requires downloading the packages and building a
VM, I compiled a list of all modules using `security.wrappers`, enabled all of
them and and diffed the resulting activation script of the system.

Here's the list:
```nix
{ ... }:

{
  nixpkgs.config.allowBroken = true; 

  security.duosec.ssh.enable = true;
  security.duosec.secretKeyFile = "/dev/null";
  security.duosec.integrationKey = "";
  security.duosec.host = "";

  security.doas.enable = true;
  security.sudo.enable = true;
  security.pam.usb.enable = true;
  security.polkit.enable = true;
  security.chromiumSuidSandbox.enable = true;

  programs.atop.enable = true;
  programs.noisetorch.enable = true;
  programs.ccache.enable = true;
  programs.wshowkeys.enable = true;
  programs.slock.enable = true;
  programs.wireshark.enable = true;
  programs.iftop.enable = true;
  programs.udevil.enable = true;
  programs.iotop.enable = true;
  programs.mtr.enable = true;
  programs.mosh.enable = true;
  programs.kbdlight.enable = true;
  programs.liboping.enable = true;
  programs.bandwhich.enable = true;
  programs.traceroute.enable = true;
  programs.x2goserver.enable = true;
  programs.wavemon.enable = true;
  programs.singularity.enable = true;
  programs.firejail.enable = true;
  programs.gamemode.enable = true;

  programs.captive-browser.enable = true;
  programs.captive-browser.interface = "";

  services.locate.enable = true;
  services.physlock.enable = true;
  services.fcron.enable = true;
  services.atd.enable = true;
  services.cron.enable = true;
  services.weechat.enable = true;
  services.mame.enable = true;
  services.mame.user = "mame";
  services.mame.emuAddr = "0.0.0.0";
  services.mame.hostAddr = "0.0.0.0";
  services.xserver.enable = true;
  services.xserver.desktopManager.cde.enable = true;
  services.xserver.desktopManager.enlightenment.enable = true;

  # mutually exclusive!
  #services.xserver.desktopManager.plasma5.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  # mutually exclusive!
  #services.opensmtpd.enable = true;
  #services.opensmtpd.serverConfiguration = "";
  #services.postfix.enable = true;
  #services.ssmtp.enable = true;
  #services.ssmtp.hostName = "";
  #services.nullmailer.enable = true;
  programs.msmtp.enable = true;

  services.gnome.gnome-keyring.enable = true;
  services.exim.enable = true;
  services.kbfs.enable = true;
  services.dbus.enable = true;
  services.smokeping.enable = true;
  services.netdata.enable = true;
  services.incron.enable = true;

  services.zabbixProxy.enable = true;
  services.zabbixProxy.server = "0.0.0.0";
  services.zabbixServer.enable = true;

  virtualisation.spiceUSBRedirection.enable = true;
  virtualisation.libvirtd.enable = true;
  virtualisation.virtualbox.host.enable = true;

  boot.supportedFilesystems = [ "ecryptfs" ];

  fileSystems."/".device = "/dev/sda";
  boot.loader.grub.device = "/dev/sda";
  networking.hostName = "a";
  networking.domain = "b";
}
```
and the script can be found by running `nix repl nixos/ -I nixos-config=test.nix`.

Now I'm sure the wrappers settings of all the modules in Nixpkgs are preserved.
