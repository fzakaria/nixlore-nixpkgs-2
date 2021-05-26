From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer never connects to its servers
Date: Wed, 26 May 2021 13:47:38 +0000
Message-ID: <96633.c848784625@nixpkgs.nixlore.dev>
In-Reply-To: <96633@nixpkgs.nixlore.dev>
References: <96633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96633#issuecomment-848784625
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that Teamviewer does not connect in my case, but since quite recently. Basically, teamviewer from Nixos unstable 5ff6700bb82 was working, but not teamviewer 15.15.5 from 83d907fd760. It prints "Ready to connect", but does not display my ID/password:
![image](https://user-images.githubusercontent.com/2164118/119670536-41b92c80-be39-11eb-8f60-399767c1f46f.png)

My service is running, but it displays an error `teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: Operation not permitted` (also reported here https://github.com/NixOS/nixpkgs/issues/44307, apparently it's not a blocking error). I also tried to restart it, no effect:
```
$ systemctl status teamviewerd.service 
● teamviewerd.service - TeamViewer remote control daemon
     Loaded: loaded (/nix/store/c78k6hrgxyb9zvfdcw07f03yily5hjxp-unit-teamviewerd.service/teamviewerd.service; enabled; vendor preset: enabled)
     Active: active (running) since Wed 2021-05-26 13:57:02 CEST; 1h 48min ago
    Process: 10738 ExecStartPre=/nix/store/nbai5k9rr4fxm3b12fffaa52mh46q8si-unit-script-teamviewerd-pre-start/bin/teamviewerd-pre-start (code=exited, status=0/SUCCESS)
    Process: 10740 ExecStart=/nix/store/nb1lbw4chw96zd6m5gvav3g229a4scyx-teamviewer-15.15.5/bin/teamviewerd -d (code=exited, status=0/SUCCESS)
   Main PID: 10742 (.teamviewerd-wr)
         IP: 120.3K in, 114.2K out
         IO: 0B read, 0B written
      Tasks: 19 (limit: 18969)
     Memory: 3.7M
        CPU: 15.573s
     CGroup: /system.slice/teamviewerd.service
             └─10742 /nix/store/nb1lbw4chw96zd6m5gvav3g229a4scyx-teamviewer-15.15.5/bin/teamviewerd -d

mai 26 13:57:02 bestos systemd[1]: Starting TeamViewer remote control daemon...
mai 26 13:57:02 bestos systemd[1]: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: Operation not permitted
mai 26 13:57:02 bestos systemd[1]: Started TeamViewer remote control daemon.

```
