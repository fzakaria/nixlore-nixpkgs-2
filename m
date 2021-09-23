From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourse NixOS test keeps restarting discourse
Date: Thu, 23 Sep 2021 14:12:59 +0000
Message-ID: <138844.c925854731@nixpkgs.nixlore.dev>
In-Reply-To: <138844@nixpkgs.nixlore.dev>
References: <138844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138844#issuecomment-925854731
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the following simplified config on my machine, Discourse starts in 4min 20s. Can you try it out?
```nix
{ pkgs, lib, ... }:

let
  adminPassword = "eYAX85qmMJ5GZIHLaXGDAoszD7HSZp5d";
  secretKeyBase = "381f4ac6d8f5e49d804dae72aa9c046431d2f34c656a705c41cd52fed9b4f6f76f51549f0b55db3b8b0dded7a00d6a381ebe9a4367d2d44f5e743af6628b4d42";
in
{
  ##
  ## System Settings
  ##

  networking.hostName = "discourse-test";

  # Firewall
  networking.firewall.allowedTCPPorts = [ 80 ];

  services.postgresql.package = pkgs.postgresql_13;

  # Forum
  services.discourse = {
    enable = true;
    hostname = "localhost";
    secretKeyBaseFile = "${pkgs.writeText "secret-key-base" secretKeyBase}";
    enableACME = false;

    # Admin user
    admin =
      { email = "test@test.org";
        username = "admin";
        fullName = "Administrator";
        passwordFile = "${pkgs.writeText "admin-pass" adminPassword}";
      };

    # Forum settings
    siteSettings = {

      # Forum description
      required =
        { title = "HackLab Demo";
          site_description = "Discuss NixOS here (if the demo worked)";
        };

    };

  };

  # UNIX users
  users.users.rnhmjoj =
    { description = "My user";
      isNormalUser = true;
      createHome = true;
      extraGroups = [ "wheel" ]; # for sudo
      password = "";  # don't do this irl
    };

  # To resize the serial console automatically
  environment.systemPackages = [ pkgs.xterm ];
  environment.shellInit = "resize > /dev/null";


  ##
  ## VM settings
  ##

  imports = [ <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix> ];

  virtualisation = {
    # Hardware
    graphics = false;
    cores = 4;
    memorySize = "4000"; # MB
    msize = 1048576;

    qemu.networkingOptions = [
      # Use SLIRP
      "-net nic,netdev=user.0,model=virtio"
      # Forward port 80/443
      "-netdev user,id=user.0,hostfwd=tcp::80-:80"
    ];
  };

}
```
