From: "chfoidl" <chfoidl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex.service always coredumps when stopped
Date: Sat, 08 Jun 2024 12:05:40 +0000
Message-ID: <173338.c2156009187@nixpkgs.nixlore.dev>
In-Reply-To: <173338@nixpkgs.nixlore.dev>
References: <173338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173338#issuecomment-2156009187
X-GitHub-Login: chfoidl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I improved @hurricanehrndz solution a bit by actually checking if the plex service has been shutdown. This is achieved by checking the existence of the PID file instead of the flat 5 second sleep:

```nix
systemd.services.plex.serviceConfig = let
  pidFile = "${config.services.plex.dataDir}/Plex Media Server/plexmediaserver.pid";
in {
  KillSignal = lib.mkForce "SIGKILL";
  Restart = lib.mkForce "no";
  TimeoutStopSec = 10;
  ExecStop = pkgs.writeShellScript "plex-stop" ''
    ${pkgs.procps}/bin/pkill --signal 15 --pidfile "${pidFile}"

    # Wait until plex service has been shutdown
    # by checking if the PID file is gone
    while [ -e "${pidFile}" ]; do
      sleep 0.1
    done

    ${pkgs.coreutils}/bin/echo "Plex shutdown successful"
  '';
  PIDFile = lib.mkForce "";
};
``
