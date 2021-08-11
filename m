From: "i-like-noodles" <i-like-noodles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create maddy nixos module
Date: Wed, 11 Aug 2021 15:19:11 +0000
Message-ID: <133256.c896917373@nixpkgs.nixlore.dev>
In-Reply-To: <133256@nixpkgs.nixlore.dev>
References: <133256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133256#issuecomment-896917373
X-GitHub-Login: i-like-noodles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did something very similar to the above, but based my serviceConfig on the example [systemd service from the upstream project](https://github.com/foxcpp/maddy/blob/master/dist/systemd/maddy.service). It contains quite a bit more of the systemd security features, so if you want to make something to include in nixpkgs I think all these things should be on! I also hooked it up to Dovecot, hence the waiting script, not sure if that's the best way of doing it.

```
serviceConfig = {
  Type = "notify";
  NotifyAccess = "main";
  User = "maddy";
  Group = "maddy";
  # https://github.com/foxcpp/maddy/blob/master/dist/systemd/maddy.service
  # cd to state directory to make sure any relative paths
  # in config will be relative to it unless handled specially.
  WorkingDirectory = "/var/lib/maddy";
  ConfigurationDirectory = "maddy";
  RuntimeDirectory = "maddy";
  StateDirectory = "maddy";
  LogsDirectory = "maddy";
  # Strict sandboxing. You have no reason to trust code written by strangers from GitHub.
  PrivateTmp = "true";
  ProtectHome = "true";
  ProtectSystem = "strict";
  ProtectKernelTunables = "true";
  ProtectHostname = "true";
  ProtectControlGroups = "true";
  # Additional sandboxing. You need to disable all of these options
  # for privileged helper binaries (for system auth) to work correctly.
  NoNewPrivileges = "true";
  PrivateDevices = "true";
  DeviceAllow = "/dev/syslog";
  RestrictSUIDSGID = "true";
  ProtectKernelModules = "true";
  MemoryDenyWriteExecute = "true";
  RestrictNamespaces = "true";
  RestrictRealtime = "true";
  LockPersonality = "true";
  # Graceful shutdown with a reasonable timeout.
  TimeoutStopSec = "7s";
  KillMode = "mixed";
  KillSignal = "SIGTERM";
  # Required to bind on ports lower than 1024.
  AmbientCapabilities = "CAP_NET_BIND_SERVICE";
  # Force all files created by maddy to be only readable by it.
  UMask = "0027";
  # Bump FD limitations. Even idle mail server can have a lot of FDs open (think
  # of idle IMAP connections, especially ones abandoned on the other end and
  # slowly timing out).
  LimitNOFILE = "131072";
  # Limit processes count to something reasonable to
  # prevent resources exhausting due to big amounts of helper
  # processes launched.
  LimitNPROC = "512";
  # Restart server on any problem.
  Restart = "on-failure";
  # ... Unless it is a configuration problem.
  RestartPreventExitStatus = "2";

  # sudo setfacl -R -m u:maddy:rX /var/lib/acme/domain.com
  ReadOnlyPaths= [
    "/var/lib/acme/domain.com"
    "/usr/lib/maddy"
  ];

  ReadWritePaths = [
    "/var/lib/maddy"
    "/run/dovecot2"
  ];

  ExecStartPre = pkgs.writeShellScript "wait-for-dovecot" ''
    while [ ! -e /run/dovecot2/lmtp-maddy ]
    do
      sleep 1
    done
    sleep 1
    exit 0
  '';
  ExecStart = "${pkgs.maddy}/bin/maddy -config ${maddyConf}";
};
```
