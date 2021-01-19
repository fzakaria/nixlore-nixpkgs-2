From: "12Boti" <12Boti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mindustry fails to start
Date: Tue, 19 Jan 2021 12:34:33 +0000
Message-ID: <109798.c762813452@nixpkgs.nixlore.dev>
In-Reply-To: <109798@nixpkgs.nixlore.dev>
References: <109798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109798#issuecomment-762813452
X-GitHub-Login: 12Boti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, after
```nix-shell --pure -p mindustry glew -I nixpkgs=channel:nixos-unstable```
and running mindustry, it prints:
```
[nix-shell:~]$ mindustry
sh: xdg-mime: command not found
[I] Initialized Discord rich presence.
No protocol specified
arc.backend.sdl.SDLError: No available video device
	at arc.backend.sdl.SdlApplication.check(SdlApplication.java:180)
	at arc.backend.sdl.SdlApplication.init(SdlApplication.java:71)
	at arc.backend.sdl.SdlApplication.<init>(SdlApplication.java:28)
	at mindustry.desktop.DesktopLauncher.main(DesktopLauncher.java:36)
[E] Failed to save local crash report.: java.lang.NullPointerException: Cannot invoke "mindustry.mod.Mods.list()" because "mindustry.Vars.mods" is null
	at mindustry.net.CrashSender.createReport(CrashSender.java:29)
	at mindustry.net.CrashSender.send(CrashSender.java:87)
	at mindustry.desktop.DesktopLauncher.handleCrash(DesktopLauncher.java:187)
	at mindustry.desktop.DesktopLauncher.main(DesktopLauncher.java:45)

[I] Sending crash report.
java.net.ConnectException: Connection refused
	at java.base/sun.nio.ch.Net.pollConnect(Native Method)
	at java.base/sun.nio.ch.Net.pollConnectNow(Net.java:660)
	at java.base/sun.nio.ch.NioSocketImpl.timedFinishConnect(NioSocketImpl.java:549)
	at java.base/sun.nio.ch.NioSocketImpl.connect(NioSocketImpl.java:597)
	at java.base/java.net.Socket.connect(Socket.java:648)
	at java.base/sun.net.NetworkClient.doConnect(NetworkClient.java:177)
	at java.base/sun.net.www.http.HttpClient.openServer(HttpClient.java:474)
	at java.base/sun.net.www.http.HttpClient.openServer(HttpClient.java:569)
	at java.base/sun.net.www.http.HttpClient.<init>(HttpClient.java:242)
	at java.base/sun.net.www.http.HttpClient.New(HttpClient.java:341)
	at java.base/sun.net.www.http.HttpClient.New(HttpClient.java:362)
	at java.base/sun.net.www.protocol.http.HttpURLConnection.getNewHttpClient(HttpURLConnection.java:1261)
	at java.base/sun.net.www.protocol.http.HttpURLConnection.plainConnect0(HttpURLConnection.java:1194)
	at java.base/sun.net.www.protocol.http.HttpURLConnection.plainConnect(HttpURLConnection.java:1082)
	at java.base/sun.net.www.protocol.http.HttpURLConnection.connect(HttpURLConnection.java:1016)
	at java.base/sun.net.www.protocol.http.HttpURLConnection.getOutputStream0(HttpURLConnection.java:1375)
	at java.base/sun.net.www.protocol.http.HttpURLConnection.getOutputStream(HttpURLConnection.java:1350)
	at arc.util.NetJavaImpl.lambda$http$0(NetJavaImpl.java:67)
	at arc.util.async.AsyncExecutor.lambda$submit$2(AsyncExecutor.java:31)
	at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:264)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1130)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:630)
	at java.base/java.lang.Thread.run(Thread.java:832)
```
Even sending the crash report fails (my internet works fine).
