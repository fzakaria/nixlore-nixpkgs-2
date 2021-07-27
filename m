From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Tue, 27 Jul 2021 09:39:34 +0000
Message-ID: <130380.c887366637@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-887366637
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it was since this update:

@bobby285271 bobby285271 force-pushed the bobby285271:switchboard branch from 9c70e10 to be5d178 22 hours ago

the `mount-pstore.service` fails to start. both after rebuild and boot

```
[root@gaming:~]# systemctl status mount-pstore.service
● mount-pstore.service
     Loaded: loaded (/nix/store/sqvm56m3hcjch6hm93iprkj2yms4hff1-unit-mount-pstore.service/mount-pstore.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Tue 2021-07-27 11:34:01 CEST; 3min 13s ago
    Process: 73344 ExecCondition=/nix/store/wl7jd9vra6wqvhbfbllnjxc92dms37av-kmod-27/bin/modprobe -b pstore (code=exited, status=0/SUCCESS)
    Process: 73346 ExecStart=/nix/store/jdxyhkqa3q589ji0y3y98aq4kppbfi01-mount-pstore.sh (code=exited, status=1/FAILURE)
   Main PID: 73346 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 173ms

Jul 27 11:33:56 gaming systemd[1]: Starting mount-pstore.service...
Jul 27 11:34:01 gaming jdxyhkqa3q589ji0y3y98aq4kppbfi01-mount-pstore.sh[73346]: Persistent Storage backend was not registered in time.
Jul 27 11:34:01 gaming systemd[1]: mount-pstore.service: Main process exited, code=exited, status=1/FAILURE
Jul 27 11:34:01 gaming systemd[1]: mount-pstore.service: Failed with result 'exit-code'.
Jul 27 11:34:01 gaming systemd[1]: Failed to start mount-pstore.service.
```
