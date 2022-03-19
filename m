From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sat, 19 Mar 2022 15:53:56 +0000
Message-ID: <153072.c1073033489@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1073033489
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried again today with latest commit from this PR. Same behavior pretty much. It connects for about a second then disconnects. I'm using Gnome with GDM on Wayland. I disabled UDP in the client settings to try to simplify things.

`nxserver.log`
```
59089 59089 2022-03-19 08:35:54 406.534 NXSERVER User 'austin' logged in from '192.168.1.11' using authentication method NX-password.
44165 44165 2022-03-19 08:35:54 646.651 NXSERVER WARNING! Cannot check WM on display :0 EEXIST
59089 59089 2022-03-19 08:35:58 170.045 NXSERVER User 'austin' from '192.168.1.11' logged out.
44165 44165 2022-03-19 08:35:58 195.930 NXSERVER WARNING! Session E5B4AB590F41027EF4C20F1DF352125C crashed on display 0.
59363 59363 2022-03-19 08:35:58 812.816 NXSERVER User 'austin' logged in from '192.168.1.11' using authentication method NX-password.
59363 59363 2022-03-19 08:35:59 081.132 NXSERVER User 'austin' from '192.168.1.11' logged out.
```

`nxerror.log`
```
Info: Handling connection from 192.168.1.11 port 46706 on Sat Mar 19 08:35:42 2022.
unable to link authority file /nix/store/f5fmp22dh4zislfkn2djkcswkb7j7l4d-nomachine-7.8.2/NX/var/tmp/nx, use /nix/store/f5fmp22dh4zislfkn2djkcswkb7j7l4d-nomachine-7.8.2/NX/var/tmp/nx-n
Authorization required, but no authorization protocol specified
Authorization required, but no authorization protocol specified
44165 59205 08:35:54 646.469 HostWmRunningHelper: WARNING! Failed to open display ':0'.
44165 44165 08:35:55 116.110 Redis: Background saving started by pid 59271.
59271 59271 08:35:55 135.198 Redis: RDB: 0 MB of memory used by copy-on-write.
Info: Connection from 192.168.1.11 port 46706 closed on Sat Mar 19 08:35:55 2022.
Info: Handler with pid 59089 terminated on Sat Mar 19 08:35:55 2022.
44165 44165 08:35:55 158.483 Redis: Background saving terminated with success.
Info: Handler started with pid 59363 on Sat Mar 19 08:35:58 2022.
Info: Handling connection from 192.168.1.11 port 46758 on Sat Mar 19 08:35:58 2022.
Info: Connection from 192.168.1.11 port 46758 closed on Sat Mar 19 08:35:59 2022.
Info: Handler with pid 59363 terminated on Sat Mar 19 08:35:59 2022.
```

Switching to X11, it doesn't crash quite the same way, just get the no session found error.

`nxserver.log`
```
44165 44165 2022-03-19 08:35:58 195.930 NXSERVER WARNING! Session E5B4AB590F41027EF4C20F1DF352125C crashed on display 0.
59363 59363 2022-03-19 08:35:58 812.816 NXSERVER User 'austin' logged in from '192.168.1.11' using authentication method NX-password.
59363 59363 2022-03-19 08:35:59 081.132 NXSERVER User 'austin' from '192.168.1.11' logged out.
44165 44165 2022-03-19 08:45:04 522.422 NXSERVER WARNING! Node localhost:4000 from session FDCDC9D253D32FBC53FFDFAEB46CF221 reported: Session with pid '24009' terminated unexpectedly.
44165 44245 2022-03-19 08:45:04 541.371 ServerPhysicalSession/ServerConnectOnDisplaySocket: ERROR! Can't connect to socket @'/tmp/.X11-unix/X1' proto UNIX.
44165 44245 2022-03-19 08:45:04 541.422 ServerPhysicalSession/ServerConnectOnDisplaySocket: Error is 111, Connection refused.
44165 44245 2022-03-19 08:45:04 541.583 ServerPhysicalSession/ServerConnectOnDisplaySocket: ERROR! Can't connect to socket @'/tmp/.X11-unix/X1' proto UNIX.
44165 44245 2022-03-19 08:45:04 541.595 ServerPhysicalSession/ServerConnectOnDisplaySocket: Error is 111, Connection refused.
44165 44245 2022-03-19 08:45:04 541.728 ServerPhysicalSession/ServerConnectOnDisplaySocket: ERROR! Can't connect to socket @'/tmp/.X11-unix/X1' proto UNIX.
44165 44245 2022-03-19 08:45:04 541.739 ServerPhysicalSession/ServerConnectOnDisplaySocket: Error is 111, Connection refused.
70761 70761 2022-03-19 08:47:33 998.395 NXSERVER User 'austin' logged in from '192.168.1.11' using authentication method NX-password.
70761 70761 2022-03-19 08:47:44 106.528 NXSERVER User 'austin' from '192.168.1.11' logged out.
```

`nxerror.log`
```
44165 59205 08:35:54 646.469 HostWmRunningHelper: WARNING! Failed to open display ':0'.
44165 44165 08:35:55 116.110 Redis: Background saving started by pid 59271.
59271 59271 08:35:55 135.198 Redis: RDB: 0 MB of memory used by copy-on-write.
Info: Connection from 192.168.1.11 port 46706 closed on Sat Mar 19 08:35:55 2022.
Info: Handler with pid 59089 terminated on Sat Mar 19 08:35:55 2022.
44165 44165 08:35:55 158.483 Redis: Background saving terminated with success.
Info: Handler started with pid 59363 on Sat Mar 19 08:35:58 2022.
Info: Handling connection from 192.168.1.11 port 46758 on Sat Mar 19 08:35:58 2022.
Info: Connection from 192.168.1.11 port 46758 closed on Sat Mar 19 08:35:59 2022.
Info: Handler with pid 59363 terminated on Sat Mar 19 08:35:59 2022.
Info: Handler started with pid 70761 on Sat Mar 19 08:47:24 2022.
Info: Handling connection from 192.168.1.11 port 48546 on Sat Mar 19 08:47:24 2022.
Info: Connection from 192.168.1.11 port 48546 closed on Sat Mar 19 08:47:44 2022.
Info: Handler with pid 70761 terminated on Sat Mar 19 08:47:44 2022.
```

Is there a particular change or commit I should try?
