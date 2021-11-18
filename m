From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Thu, 18 Nov 2021 12:00:44 +0000
Message-ID: <141650.c972801112@nixpkgs.nixlore.dev>
In-Reply-To: <141650@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#issuecomment-972801112
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added this to my configuration:
```
imports = [ ./agate.nix ];
services.agate.enable = true;
services.agate.contentDir = "/path/to/gemini";
services.agate.hostnames = [ "myhost.com" ];
```
But agate failed to start:
```
$ systemctl status agate
● agate.service - Agate
     Loaded: loaded (/etc/systemd/system/agate.service; enabled; vendor preset: enabled)
     Active: activating (auto-restart) (Result: exit-code) since Thu 2021-11-18 10:58:08 MSK; 2s ago
    Process: 235029 ExecStart=/nix/store/8wh259r9zs38yg0ilr2wd52f4x16wnfh-unit-script-agate-start/bin/agate-start (code=exited, status=1/FAILURE)
   Main PID: 235029 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 75ms

Nov 18 10:58:08 hostname systemd[1]: agate.service: Main process exited, code=exited, status=1/FAILURE
Nov 18 10:58:08 hostname systemd[1]: agate.service: Failed with result 'exit-code'.
```
