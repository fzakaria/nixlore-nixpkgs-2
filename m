From: "hernad" <hernad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/proxmox-image: fix SIGABRT during image generation
Date: Tue, 04 Apr 2023 22:06:50 +0000
Message-ID: <224282.c1496663199@nixpkgs.nixlore.dev>
In-Reply-To: <224282@nixpkgs.nixlore.dev>
References: <224282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224282#issuecomment-1496663199
X-GitHub-Login: hernad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best what I have achieved is reset to starting commit, then making commit which contains fix and add option.

Let me explain diskSize usage option with an example:

### flake.nix

<pre>
{
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";

    nixos-generators = {
      url = "github:nix-community/nixos-generators";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = { self, nixpkgs, nixos-generators, ... }: {

    packages.x86_64-linux = {

      proxmox = nixos-generators.nixosGenerate {
        system = "x86_64-linux";

        modules = [
          # nixos configuration:
          ./proxmox.nix
        ];
        format = "proxmox";
      };
    };
  };
}
</pre>

### proxmox.nix

<pre>
{ config, lib, pkgs, ... }:
{
  services.sshd.enable = true;
  services.nginx.enable = false;
  networking.firewall.allowedTCPPorts = [ 22 ];
  users.users.root.password = "nixos";
  services.openssh.permitRootLogin = lib.mkDefault "yes";
  services.getty.autologinUser = lib.mkDefault "root";
  system.stateVersion = "22.11";
  environment.systemPackages = with pkgs; [
      htop
  ];

  proxmox = {
      diskSize = 40960;
      #Additional options appended to qemu-server.conf
      qemuExtraConf = {
          cpu = "host";
          onboot = 1;
        };
       qemuConf = {
          cores = 2;
          memory = 2048;
          bios = "seabios";
          name = "nixos-${config.system.nixos.label}";
          #virtio0 = "ceph:vm-123-disk-0";
       };
  };
}
</pre>

### Usage

Creating proxmox image 2 cpu, 2GB RAM, 40GB size

<pre>
nix build .#proxmox
</pre>
