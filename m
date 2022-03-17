From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Thu, 17 Mar 2022 21:47:08 +0000
Message-ID: <156096.c1071557992@nixpkgs.nixlore.dev>
In-Reply-To: <156096@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#issuecomment-1071557992
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built this locally. The container startup fails while trying to bind-mount `/nix/var/nix/daemon-socket` into the container:

```
machine # [    5.364468] systemd[1]: Starting Container 'webserver'...
machine # [    5.448067] container webserver[879]: Spawning container webserver on /var/lib/containers/webserver.
machine # [    5.448712] container webserver[879]: Press ^] three times within 1s to kill container.
machine # [    5.450500] container webserver[885]: Failed to stat /nix/var/nix/daemon-socket: No such file or directory
machine # [    5.454873] systemd[1]: container@webserver.service: Main process exited, code=exited, status=1/FAILURE
machine # [    5.455510] systemd[1]: container@webserver.service: Failed with result 'exit-code'.
machine # [    5.456098] systemd[1]: Failed to start Container 'webserver'.
machine # [    5.763319] systemd[1]: container@webserver.service: Scheduled restart job, restart counter is at 2.
machine # [    5.769093] systemd[1]: Stopped Container 'webserver'.
machine # [    5.770123] systemd[1]: Starting Container 'webserver'...
```

I ran the interactive test driver, and looked at the VM. Indeed `/nix/var/nix/daemon-socket` doesn't exist, because `nix-daemon.socket` failed to activate:

```
[  237.187747] systemd[1]: Nix Daemon Socket was skipped because of a failed condition check (ConditionPathIsReadWrite=/nix/var/nix/daemon-socket).
```
