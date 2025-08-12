From: "SoarinFerret" <SoarinFerret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meshcentral agent
Date: Tue, 12 Aug 2025 07:28:33 +0000
Message-ID: <167527.c3178058115@nixpkgs.nixlore.dev>
In-Reply-To: <167527@nixpkgs.nixlore.dev>
References: <167527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167527#issuecomment-3178058115
X-GitHub-Login: SoarinFerret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the module I built for myself - this does not build the remote desktop functionality since I am on wayland, and I primarily use this on servers. I may look into getting this packaged in nixpkgs, but there are a few limitations:

* have to disable hardening otherwise we get buffer overflow error during runtime
* have to copy binary out of nix cache since the db *has* to run in same directory as executable (not the working directory, unfortunately)

Hopefully someone with more time can look at this more and can overcome some of the issues.

```
{ config, pkgs, lib, fetchFromGitHub, types, systemd, ... }:

with lib;

let

    cfg = config.services.meshcentral-agent;

    agent = pkgs.stdenv.mkDerivation {
      pname = "meshagent";
      version = "2025-03-19";
      hardeningDisable = [ "fortify" "pie" "relro" ]; # Disable hardening for due to buffer overflow issues

      src = pkgs.fetchFromGitHub {
        owner = "Ylianst";
        repo = "MeshAgent";
        rev = "add1d7fef3b341a3474fbce86cdab54ddcde2af9"; # or a release tag like "v0.9.99"
        sha256 = "sha256-eqtGH4R5FnT8bSrzmNKS47+0D+dx123njO3Wj1wus9g=";
      };

      nativeBuildInputs = [ pkgs.gnumake ];
      buildInputs = [
        pkgs.openssl
        pkgs.zlib
        pkgs.libunwind
      ];

      buildPhase = ''
        make -f makefile linux ARCHID=6 KVM=0 -j8
      '';

      installPhase = ''
        mkdir -p $out/bin
        cp meshagent_x86-64 $out/bin/meshagent
      '';
    };

    # create meshagent.msh file using the provided configuration
    meshagentConfig = pkgs.writeText "meshagent.msh"
        ''
        MeshName=${cfg.meshName}
        MeshType=2
        MeshID=${cfg.meshId}
        ServerID=${cfg.serverId}
        MeshServer=${cfg.meshServer}
        InstallFlags=2
        webSocketMaskOverride=0
        disableUpdate=1
        noUpdateCoreModule=1
        '';

    setupScript = pkgs.writeShellScript "meshagent-setup" ''
        #!/usr/bin/env bash
        mkdir -p /var/lib/meshagent
        cp ${agent}/bin/meshagent /var/lib/meshagent/meshagent
        cp ${meshagentConfig} /var/lib/meshagent/meshagent.msh
        '';
in
{

  options = {
    services.meshcentral-agent = {
      enable = mkEnableOption "MeshCentral Agent";
      meshName = mkOption {
        type = lib.types.str;
        example = "Servers";
        description = "The name of the MeshCentral Mesh / group to be stored in.";
      };
      meshId = mkOption {
        type = lib.types.str;
        example = "0xAAAAAAAAAAAAAAAAAABBBBBBBBBBBBCCCCCCCCCC";
        description = "The Mesh ID for the MeshCentral server.";
      };
      serverId = mkOption {
        type = lib.types.str;
        example = "AAAAAAAAAAAAABBBBBBBBBBBBCCCCCCCCCCC";
        description = "The Server ID for the MeshCentral server.";
      };
      meshServer = mkOption {
        type = lib.types.str;
        example = "wss://mesh.example.com:443/agent.ashx";
        description = "The WebSocket server URL for the MeshCentral agent.";
      };
    };
  };

  config = mkIf cfg.enable {
    systemd.services.meshcentral-agent = {
      description = "MeshCentral Agent";
      after = [ "network.target" ];
      serviceConfig = {
        ExecStartPre = "${pkgs.bash}/bin/bash ${setupScript}";
          ExecStart = "${pkgs.bash}/bin/bash -lc '/var/lib/meshagent/meshagent run'";
          Restart = "on-failure";
          RestartSec = "5s";
          User = "root";
          StandardOutput = "journal";
          StandardError = "journal";
      };
      wantedBy = [ "multi-user.target" ];
    };
    # Ensure the agent binary is available
    environment.systemPackages = [ agent ];
  };

}
```
