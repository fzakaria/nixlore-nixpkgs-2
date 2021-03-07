From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container start fails if tha container was built with flakes
Date: Sun, 07 Mar 2021 16:56:16 +0000
Message-ID: <115257.c792310536@nixpkgs.nixlore.dev>
In-Reply-To: <115257@nixpkgs.nixlore.dev>
References: <115257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115257#issuecomment-792310536
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sudo nixos-container start work                                                                                                                   ✔ 
Job for container@work.service failed because a timeout was exceeded.
See "systemctl status container@work.service" and "journalctl -xe" for details.
/run/current-system/sw/bin/nixos-container: failed to start container
 systemctl status container@work.service                                                                                                        
Found existing alias for "systemctl". You should use: "sc"
● container@work.service - Container 'work'
     Loaded: loaded (/nix/store/gadyn38r4f0xxxdsr4ycxn81a91kshxv-unit-container-.service/container@.service; static)
     Active: failed (Result: exit-code) since Sun 2021-03-07 17:53:24 CET; 1min 50s ago
    Process: 5601 ExecStartPre=/nix/store/hffai19zzsvk1a5kfykph0x7i7qa809c-unit-script-container_-pre-start/bin/container_-pre-start (code=exited, status=0/SUCCESS)
    Process: 5609 ExecStart=/nix/store/aswy5f2gvkhildm69cryzh5449i87djg-unit-script-container_-start/bin/container_-start (code=exited, status=1/FAILURE)
   Main PID: 5609 (code=exited, status=1/FAILURE)
     Status: "Terminating..."
      Error: 17 (File exists)
         IP: 0B in, 0B out
        CPU: 57ms

mar 07 17:53:24 nixos systemd[1]: container@work.service: Scheduled restart job, restart counter is at 6.
mar 07 17:53:24 nixos systemd[1]: Stopped Container 'work'.
mar 07 17:53:24 nixos systemd[1]: container@work.service: Start request repeated too quickly.
mar 07 17:53:24 nixos systemd[1]: container@work.service: Failed with result 'exit-code'.
mar 07 17:53:24 nixos systemd[1]: Failed to start Container 'work'.
```
