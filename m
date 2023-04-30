From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with rtkit daemon
Date: Sun, 30 Apr 2023 12:12:42 +0000
Message-ID: <176800.c1529011812@nixpkgs.nixlore.dev>
In-Reply-To: <176800@nixpkgs.nixlore.dev>
References: <176800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176800#issuecomment-1529011812
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here. I'm on nixpgs cc4bb87f5457ba06  (above 22.11)
Note, that the following patch might by used as a workaround (but hardly as a solution, because of security issues).
```
diff -ruN ./result/rtkit-daemon.service.in ./rtkit/rtkit-daemon.service.in
--- ./rtkit-daemon.service.in	1970-01-01 04:00:01.000000000 +0400
+++ ./rtkit-daemon.service.in	2023-04-30 16:24:13.800639661 +0400
@@ -19,7 +19,7 @@
 Description=RealtimeKit Scheduling Policy Service
 
 [Service]
-ExecStart=@LIBEXECDIR@/rtkit-daemon
+ExecStart=@LIBEXECDIR@/rtkit-daemon --no-drop-privileges
 Type=dbus
 BusName=org.freedesktop.RealtimeKit1
 NotifyAccess=main
```
