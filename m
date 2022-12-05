From: "hurricanehrndz" <hurricanehrndz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex.service always coredumps when stopped
Date: Mon, 05 Dec 2022 19:29:09 +0000
Message-ID: <173338.c1338026447@nixpkgs.nixlore.dev>
In-Reply-To: <173338@nixpkgs.nixlore.dev>
References: <173338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173338#issuecomment-1338026447
X-GitHub-Login: hurricanehrndz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my testing I have come to believe this is due to[ bubblewrap not forwarding kill signals ](https://github.com/containers/bubblewrap/pull/402) to child processes.

Plex additionally has a shutdown service that takes sometime, but quits this process if the parent process is terminated:
```
Dec 05 11:21:18 DeepThought systemd[1]: Stopping Plex Media Server...
Dec 05 11:21:18 DeepThought PlexMediaServer[199099]: Shutting down with signal 15 (Terminated)
Dec 05 11:21:18 DeepThought PlexMediaServer[199099]: Ordered to stop server.
Dec 05 11:21:18 DeepThought PlexMediaServer[199099]: Stopping server...
Dec 05 11:21:18 DeepThought PlexMediaServer[199099]: HttpServer: Stopping server.
Dec 05 11:21:18 DeepThought PlexMediaServer[199099]: MetadataItemClusterRequestHandler: a shutdown event has been received
Dec 05 11:21:18 DeepThought PlexMediaServer[199099]: TranscodeJobManager: [Running] onServerShutdown
Dec 05 11:21:18 DeepThought PlexMediaServer[199099]: TranscodeJobManager: [Running] -> [Shutdown]
Dec 05 11:21:18 DeepThought PlexMediaServer[199099]: Server stopped.
Dec 05 11:21:18 DeepThought PlexMediaServer[199099]: NetworkService: Stopping advertisement.
Dec 05 11:21:18 DeepThought PlexMediaServer[199099]: Network Service: Error in advertiser handle read: 125 (Operation canceled) socket=73
Dec 05 11:21:18 DeepThought PlexMediaServer[199099]: Server is already in shutdown mode, ignoring this signal...
Dec 05 11:21:18 DeepThought PlexMediaServer[199099]: Killing plug-ins.
Dec 05 11:21:18 DeepThought PlexMediaServer[199291]: Received SIGTERM: Software termination signal.
Dec 05 11:21:18 DeepThought PlexMediaServer[199291]: Received SIGTERM: Software termination signal.
Dec 05 11:21:18 DeepThought PlexMediaServer[199291]: Parent process no longer present; exiting
Dec 05 11:21:18 DeepThought PlexMediaServer[199291]: [I] device_manager_t::term
Dec 05 11:21:18 DeepThought PlexMediaServer[199291]: [I] device_manager_t::term. Stop all devices
Dec 05 11:21:18 DeepThought PlexMediaServer[199291]: [I] device_manager_t::term. Shut down all device auxes
Dec 05 11:21:18 DeepThought PlexMediaServer[199291]: [I] tvbutler_aux_t::term
Dec 05 11:21:18 DeepThought PlexMediaServer[199291]: [I] web_server_t::stop. Web server is stopped
Dec 05 11:21:18 DeepThought PlexMediaServer[199291]: [I] device_manager_t::term
Dec 05 11:21:18 DeepThought PlexMediaServer[199291]: [I] device_manager_t::term. Stop all devices
Dec 05 11:21:18 DeepThought PlexMediaServer[199291]: [I] device_manager_t::term. Shut down all device auxes
Dec 05 11:21:18 DeepThought PlexMediaServer[199291]: [I] broker_t::shutdown. Shutdown is completed.
Dec 05 11:21:23 DeepThought systemd[1]: plex.service: State 'final-sigterm' timed out. Killing.
Dec 05 11:21:23 DeepThought systemd[1]: plex.service: Killing process 199217 (Plex Script Hos) with signal SIGKILL.
Dec 05 11:21:23 DeepThought systemd[1]: plex.service: Killing process 199327 (Plex Script Hos) with signal SIGKILL.
Dec 05 11:21:23 DeepThought systemd[1]: plex.service: Killing process 199271 (Plex Script Hos) with signal SIGKILL.
Dec 05 11:21:23 DeepThought systemd[1]: plex.service: Killing process 199332 (Plex Script Hos) with signal SIGKILL.
Dec 05 11:21:23 DeepThought systemd[1]: plex.service: Killing process 199333 (Plex Script Hos) with signal SIGKILL.
Dec 05 11:21:23 DeepThought systemd[1]: plex.service: Killing process 199338 (n/a) with signal SIGKILL.
Dec 05 11:21:23 DeepThought systemd[1]: plex.service: Failed with result 'timeout'.
Dec 05 11:21:23 DeepThought systemd[1]: Stopped Plex Media Server.
```
I was able to work around these issues by writing a script
```
{ pkgs, lib, config, ... }:

let
  pidFile = "${config.services.plex.dataDir}/Plex Media Server/plexmediaserver.pid";
in
{
  services.plex = {
    enable = true;
    openFirewall = true;
  };
  systemd.services.plex.serviceConfig = {
    KillSignal = lib.mkForce "SIGKILL";
    Restart = lib.mkForce "no";
    TimeoutStopSec = 10;
    ExecStop = pkgs.writeScript "plex-stop" ''
      #!${pkgs.bash}/bin/bash

      ${pkgs.procps}/bin/pkill --signal 15 --pidfile "${pidFile}"
      ${pkgs.coreutils}/bin/sleep 5
    '';
    PIDFile = lib.mkForce "";
  };
}

```
