From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'Teamviewer' terminated by Segmentation fault (core dumped)
Date: Wed, 22 Dec 2021 20:40:42 +0000
Message-ID: <151784.c999867857@nixpkgs.nixlore.dev>
In-Reply-To: <151784@nixpkgs.nixlore.dev>
References: <151784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151784#issuecomment-999867857
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the problem occurs, the daemon remains up bot prints some session error message:

```bash
$ sudo teamviewerd -f
Invalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 keyInvalid MIT-MAGIC-COOKIE-1 key
```

the crash actually occurs with the teamviewer client that is run server side:

```bash
$ teamviewer

Init...
CheckCPU: SSE2 support: yes
Checking setup...
Launching TeamViewer ...
Launching TeamViewer GUI ...
Segmentation fault (core dumped)
```

Most likely we should be able to debug what is the actual problem by loading the core dump from `gdb`.

I tried to reset the content under `/var/lib/teamviewer` but it did not fix the issue.

There does not seem to be much helping information in the daemon log other then that the client disconnected:

```log
# ..
2021/12/22 15:37:39.463 608305 139738388338240 S!! EmergingUdpConnection::AsyncSendTo::Handler Send error system:101 to 2605:380:58:351:188:172:251:37:5938
2021/12/22 15:37:39.463 608305 139738388338240 S!! EmergingUdpConnection::AsyncSendTo::Handler Send error system:101 to 2605:380:57:351:162:250:7:75:5938
2021/12/22 15:37:39.463 608305 139738388338240 S!! EmergingUdpConnection::AsyncSendTo::Handler Send error system:101 to 2a00:11c0:2d:351:162:250:3:72:5938
2021/12/22 15:37:39.463 608305 139738388338240 S!! EmergingUdpConnection::AsyncSendTo::Handler Send error system:101 to 2607:f0d0:2702:df::3:5938
2021/12/22 15:37:39.463 608305 139738388338240 S!! EmergingUdpConnection::AsyncSendTo::Handler Send error system:101 to 2605:380:32:351:162:250:5:69:5938
# ..
2021/12/22 15:37:53.242 608305 139738237367872 S!! TcpProcessConnector::HandleRead error 104 reading from process 608376: Connection reset by peer, Errorcode=104
2021/12/22 15:37:53.243 608305 139738237367872 S   TcpProcessConnector::CloseConnection(): PID=608376
2021/12/22 15:37:53.243 608305 139738237367872 S!! InterProcessNetwork::ProcessDisconnected(): ReadFailed session=450215437 ptype=2, Errorcode=104
2021/12/22 15:37:53.243 608305 139738237367872 S   ProcessControlBase[2]::ProcessDisconnected: Process pid 608376 in session 450215437 disconnected
2021/12/22 15:37:53.243 608305 139738237367872 S   OSSessionControl[2]::TerminateWindowsSession(): terminating TVSession 1535482027 in WindowsSession 450215437 isOutgoing: 0 
2021/12/22 15:37:53.243 608305 139738237367872 S   SessionControl::TerminateSession: Session termination reason IPC_Error
2021/12/22 15:37:53.243 608305 139738237367872 S   TcpProcessConnector::CloseConnection(): Shutdown socket returned error 107: Transport endpoint is not connected
2021/12/22 15:37:53.243 608305 139738237367872 S   NetworkControl::UpdateOnlineState alwaysOnline=0 delayOffline=0 otherProcess=0 restart=0 termsOfUseAccepted=1
2021/12/22 15:37:53.243 608305 139738237367872 S   TeamViewer is going offline!
# ..
```
