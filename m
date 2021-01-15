From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/docker: wait for docker service
Date: Fri, 15 Jan 2021 13:52:29 +0000
Message-ID: <109418.c760954026@nixpkgs.nixlore.dev>
In-Reply-To: <109418@nixpkgs.nixlore.dev>
References: <109418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109418#issuecomment-760954026
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Socket activation for Docker is working just fine - see https://github.com/NixOS/nixpkgs/pull/108960#pullrequestreview-569152521

Just for testing sake:
```nix
{ config, pkgs, lib, ... }:
{
  systemd.services.docker.serviceConfig.ExecStart = with lib; let
    cfg = config.virtualisation.docker;
  in [
    ""
            ''
              ${cfg.package}/bin/dockerd \
                --group=docker \
                --host=fd:// \
                --log-driver=${cfg.logDriver} \
                ${optionalString (cfg.storageDriver != null) "--storage-driver=${cfg.storageDriver}"} \
                ${optionalString cfg.liveRestore "--live-restore" } \
                ${optionalString cfg.enableNvidia "--add-runtime nvidia=${pkgs.nvidia-docker}/bin/nvidia-container-runtime" } \
                ${cfg.extraOptions}
            ''
  ];
  virtualisation.docker.enable = true;
  virtualisation.docker.listenOptions = ["/tmp/docker.sock" "/run/docker.sock"];
}
```

This reverts the rogue change I introduced and passes two unix sockets to Docker daemon. You can see from the logs that:
```
Jan 15 15:48:49 nixos dockerd[11567]: time="2021-01-15T15:48:49.419707431+02:00" level=info msg="Daemon has completed initialization"
Jan 15 15:48:49 nixos dockerd[11567]: time="2021-01-15T15:48:49.430896238+02:00" level=info msg="API listen on /tmp/docker.sock"
Jan 15 15:48:49 nixos dockerd[11567]: time="2021-01-15T15:48:49.433524303+02:00" level=info msg="API listen on /run/docker.sock"
```
socket activation actually works.
