From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 13 Mar 2022 20:54:36 +0000
Message-ID: <153072.c1066180368@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1066180368
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this with the commit from @talyz, and I can connect but I get "No available sessions on this server." Tried with X11 and Wayland. In the logs I see `2846 2885 2022-03-13 13:41:46 216.850 ServerPhysicalSession/ServerConnectOnDisplaySocket: ERROR! Can't connect to socket @'/tmp/.X11-unix/X0' proto UNIX.
2846 2885 2022-03-13 13:41:46 216.908 ServerPhysicalSession/ServerConnectOnDisplaySocket: Error is 11, Resource temporarily unavailable.`.

Tried restarting `nxserver`, no change.

Logs from Wayland tries:

`nxerror.log`
```
unable to link authority file /nix/store/f5fmp22dh4zislfkn2djkcswkb7j7l4d-nomachine-7.8.2/NX/var/tmp/nx, use /nix/store/f5fmp22dh4zislfkn2djkcswkb7j7l4d-nomachine-7.8.2/NX/var/tmp/nx-n
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
17825 18615 13:57:55 023.348 HostWmRunningHelper: WARNING! Failed to open display ':0'.
```

`nxserver.log`
```
17825 17825 2022-03-13 13:57:55 023.507 NXSERVER WARNING! Cannot check WM on display :0 EEXIST
17825 17825 2022-03-13 13:57:56 336.825 NXSERVER WARNING! CF22B6BE5D99CDA73A82CFC52D9367AB nxnode died with exit code 6.
17825 17825 2022-03-13 13:57:56 434.450 NXSERVER WARNING! Session CF22B6BE5D99CDA73A82CFC52D9367AB crashed on display 0.
```
