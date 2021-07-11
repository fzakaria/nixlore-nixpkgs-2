From: "il2020" <il2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer never connects to its servers
Date: Sun, 11 Jul 2021 11:49:43 +0000
Message-ID: <96633.c877785823@nixpkgs.nixlore.dev>
In-Reply-To: <96633@nixpkgs.nixlore.dev>
References: <96633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96633#issuecomment-877785823
X-GitHub-Login: il2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. Teamviewer doesn't connect at all.

![image](https://user-images.githubusercontent.com/77854832/125193745-a2f85c00-e23d-11eb-805f-9ccb2a45530a.png)

```
$ systemctl status teamviewerd.service 
● teamviewerd.service - TeamViewer remote control daemon
     Loaded: loaded (/nix/store/lbi1ffydj5vc8s4xhya4l6n6wany4s0d-unit-teamviewerd.service/teamviewerd.service; enabled; vendor preset: enabled)
     Active: active (running) since Sun 2021-07-11 14:39:08 MSK; 8min ago
    Process: 15965 ExecStartPre=/nix/store/n5s33cq2kg5bss6374nx6y74gcmdvbdq-unit-script-teamviewerd-pre-start/bin/teamviewerd-pre-start (code=exited, status=0/SUCCESS)
    Process: 15967 ExecStart=/nix/store/6m8nbm7wxd9rhm23j6644y58vqwm7kj0-teamviewer-15.15.5/bin/teamviewerd -d (code=exited, status=0/SUCCESS)
   Main PID: 15969 (.teamviewerd-wr)
         IP: 85.8K in, 95.1K out
         IO: 696.0K read, 20.0K written
      Tasks: 19 (limit: 19062)
     Memory: 5.5M
        CPU: 1.603s
     CGroup: /system.slice/teamviewerd.service
             └─15969 /nix/store/6m8nbm7wxd9rhm23j6644y58vqwm7kj0-teamviewer-15.15.5/bin/teamviewerd -d

jul 11 14:39:08 mi systemd[1]: Starting TeamViewer remote control daemon...
jul 11 14:39:08 mi systemd[1]: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: Operation not permitted
jul 11 14:39:08 mi systemd[1]: Started TeamViewer remote control daemon.
```
