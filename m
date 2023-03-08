From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexttrace: init at 1.1.3
Date: Wed, 08 Mar 2023 02:12:11 +0000
Message-ID: <218771.c1459159821@nixpkgs.nixlore.dev>
In-Reply-To: <218771@nixpkgs.nixlore.dev>
References: <218771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218771#issuecomment-1459159821
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the module we can also be a bit more explicit without much added effort since this is a small module:
```nix
{ config, lib, pkgs, ... }:

let
  cfg = config.programs.nexttrace;
in
{
  options.programs.nexttrace = {
    enable = lib.mkEnableOption (lib.mdDoc "Nexttrace to the global environment and configure a setcap wrapper for it");
    package = lib.mkPackageOptionMD pkgs "nexttrace" { };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ cfg.package ];

    security.wrappers.nexttrace = {
      owner = "root";
      group = "root";
      capabilities = "cap_net_raw,cap_net_admin+eip";
      source = "${lib.getExe cfg.package}";
    };
  };
}
```
