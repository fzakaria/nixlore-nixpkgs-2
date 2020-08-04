From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Tue, 04 Aug 2020 19:51:51 +0000
Message-ID: <92106.c668792843@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-668792843
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I couldn't get this to run by now. It worked fine with the default group. But when I changed It I got errors.

This is my config: 
```
  users.groups.download.members = [ "transmission" ];
  services.transmission = {
    enable = true;
    group = "download";
    settings = {
      download-dir = "/var/download/finished/unsorted";
      incomplete-dir = "/var/download/incoming";
      incomplete-dir-enable = true;
      message-level = 1;
      umask = "002";
      rpc-whitelist-enabled = false;
      rpc-host-whitelist-enabled = false;
    };
  };
```

this is the error I got:

```
● transmission.service - Transmission BitTorrent Service
   Loaded: loaded (/nix/store/1rsgbg7b7597pqi1dw983yvh908djvgv-unit-transmission.service/transmission.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Tue 2020-08-04 19:47:29 UTC; 3min 57s ago
  Process: 15678 ExecStartPre=/nix/store/m7jslzddw7z6cfd43kgkq3447n6pvwdw-transmission-prestart (code=exited, status=0/SUCCESS)
  Process: 15681 ExecStart=/nix/store/09xnsjvhpa1ng77pb0ms0ypn84jj8a7n-transmission-2.94/bin/transmission-daemon -f (code=exited, status=203/EXEC)
 Main PID: 15681 (code=exited, status=203/EXEC)

Aug 04 19:47:29 yellow systemd[1]: Starting Transmission BitTorrent Service...
Aug 04 19:47:29 yellow m7jslzddw7z6cfd43kgkq3447n6pvwdw-transmission-prestart[15678]: + /nix/store/ghvr5vcnk3b7c8cfx5byda39ha5ssby4-jq-1.6-bin/bin/jq --slurp add /nix/store/akmzval33pj6qdgqfc7dakkdcwfhwfiz-settings.jso>
Aug 04 19:47:29 yellow m7jslzddw7z6cfd43kgkq3447n6pvwdw-transmission-prestart[15678]: + install -D -m 600 -o transmission -g download /dev/stdin /var/lib/transmission/.config/transmission-daemon/settings.json
Aug 04 19:47:29 yellow systemd[1]: Started Transmission BitTorrent Service.
Aug 04 19:47:29 yellow systemd[1]: transmission.service: Main process exited, code=exited, status=203/EXEC
Aug 04 19:47:29 yellow systemd[1]: transmission.service: Failed with result 'exit-code'.
```
