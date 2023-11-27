From: "jeslinmx" <jeslinmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp isn't working
Date: Mon, 27 Nov 2023 03:45:28 +0000
Message-ID: <213177.c1827081412@nixpkgs.nixlore.dev>
In-Reply-To: <213177@nixpkgs.nixlore.dev>
References: <213177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213177#issuecomment-1827081412
X-GitHub-Login: jeslinmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using it with @WolfangAukang's module works with the caveat that you have to manually run `sudo warp-svc`. The systemd unit doesn't work, so it has to be disabled with `systemd.services.warp-svc.enable = false;`. Specifically, it willl constantly restart (and on my system, causes the fans to go full tilt) due to these problems:
```
2023-11-27T02:07:45.980Z  WARN main_loop: warp::warp::dns_forwarding::linux: Couldn't associate address to localhost e=Os { code: 2, kind: NotFound, message: "No such file or directory" } ip=fd01:db8:1111::2
2023-11-27T02:07:45.981Z  WARN main_loop: warp::warp::dns_forwarding::linux: Couldn't associate address to localhost e=Os { code: 2, kind: NotFound, message: "No such file or directory" } ip=fd01:db8:1111::3
2023-11-27T02:07:45.981Z  WARN main_loop: warp::warp: Unable to bind local UDP socket error=Os { code: 99, kind: AddrNotAvailable, message: "Cannot assign requested address" } sockaddr=[fd01:db8:1111::2]:53
2023-11-27T02:07:45.981Z  WARN main_loop: warp::warp: Unable to bind local TCP socket error=Os { code: 99, kind: AddrNotAvailable, message: "Cannot assign requested address" } sockaddr=[fd01:db8:1111::2]:53
2023-11-27T02:07:45.981Z  WARN main_loop: warp::warp: Unable to bind local UDP socket error=Os { code: 99, kind: AddrNotAvailable, message: "Cannot assign requested address" } sockaddr=[fd01:db8:1111::3]:53
2023-11-27T02:07:45.981Z  WARN main_loop: warp::warp: Unable to bind local TCP socket error=Os { code: 99, kind: AddrNotAvailable, message: "Cannot assign requested address" } sockaddr=[fd01:db8:1111::3]:53
WARN main_loop: warp::warp::log_helpers: Failed to bind some UDP ports, but could not identify cause because: lsof command not found or does not accept valid input
Caused by:
   No such file or directory (os error 2)
2023-11-27T02:07:45.982Z ERROR main_loop: warp::warp::dns_recovery::unix: Error setting DNS servers Os { code: 30, kind: ReadOnlyFilesystem, message: "Read-only file system" }
```
So the problem is caused by the user systemd uses to run warp-svc not having the permissions to dynamically change the DNS server, bind UDP and TCP sockets, and possibly bind addresses to localhost.

Does anyone with deeper Linux/NixOS know how to give the user this permission?
