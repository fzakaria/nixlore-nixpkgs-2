From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-seccomp-bpf-hook: move to linuxPackages
Date: Tue, 01 Sep 2020 08:45:54 +0000
Message-ID: <96892.c684591780@nixpkgs.nixlore.dev>
In-Reply-To: <96892@nixpkgs.nixlore.dev>
References: <96892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96892#issuecomment-684591780
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should work:
```nix

{ config, pkgs, ... }:
{
  boot.kernelPackages = pkgs.linuxPackages_latest;

  virtualisation = {
    podman.enable = true;
    containers.containersConf.extraConfig = ''
      [engine]
      hooks_dir = [
        "${config.boot.kernelPackages.oci-seccomp-bpf-hook}",
      ]
    '';
  };
}
```
