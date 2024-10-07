From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [restic] Allow backup without prune/check
Date: Mon, 07 Oct 2024 10:38:10 +0000
Message-ID: <216457.c2396554894@nixpkgs.nixlore.dev>
In-Reply-To: <216457@nixpkgs.nixlore.dev>
References: <216457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216457#issuecomment-2396554894
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be useful for each host and job to have its own retention settings.

Here is an idea of how to do it:
```nix
services.restic.backups =
  let
    pruneOpts = [
      "--keep-within 7d"
      "--keep-daily 7"
      "--keep-weekly 6"
      "--keep-monthly 6"
    ];
    repository = "s3:https://blah";
    mkForgetScript = name: ''
      restic-${name} forget --host ${config.networking.hostName} ${lib.concatStringsSep " " pruneOpts}
    '';
  in
    {
      backup = {
        inherit repository;
        # this will forget after each backup
        backupCleanupCommand = mkForgetScript "backup";
        runCheck = false;
        # ...
      };
    };
    {
      # prune should only be ran on one host
      prune = {
        inherit repository pruneOpts;
        timerConfig = {
          onCalendar  = "weekly";
          persistent = true;
          randomizedDelaySec = "15m";
        };
        # ...
      };
    };
```
