From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-tools: adb: failed to check server version: protocol fault
Date: Thu, 09 Nov 2023 15:01:09 +0000
Message-ID: <253093.c1803998351@nixpkgs.nixlore.dev>
In-Reply-To: <253093@nixpkgs.nixlore.dev>
References: <253093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253093#issuecomment-1803998351
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu , you are right. It works as you suggest ! Thank you very much for this.

> Could you stop ADB and then run `ADB_TRACE=all adb server -a` and then `ADB_TRACE=all adb devices`?


```
~ ADB_TRACE=all adb server -a
adb D 11-09 15:56:14 43349 43349 adb_trace.cpp:187] Android Debug Bridge version 1.0.41
adb D 11-09 15:56:14 43349 43349 adb_trace.cpp:187] Version 34.0.1-android-tools
adb D 11-09 15:56:14 43349 43349 adb_trace.cpp:187] Installed as /nix/store/8yfx64gf21f95k2j0qicbgsrksvvns8x-android-tools-34.0.1/bin/adb
adb D 11-09 15:56:14 43349 43349 adb_trace.cpp:187]
adb D 11-09 15:56:14 43350 43350 adb_trace.cpp:187] Android Debug Bridge version 1.0.41
adb D 11-09 15:56:14 43350 43350 adb_trace.cpp:187] Version 34.0.1-android-tools
adb D 11-09 15:56:14 43350 43350 adb_trace.cpp:187] Installed as /nix/store/8yfx64gf21f95k2j0qicbgsrksvvns8x-android-tools-34.0.1/bin/adb
adb D 11-09 15:56:14 43350 43350 adb_trace.cpp:187]

➜  ~ ADB_TRACE=all adb devices
adb D 11-09 15:57:24 43377 43377 adb_trace.cpp:187] Android Debug Bridge version 1.0.41
adb D 11-09 15:57:24 43377 43377 adb_trace.cpp:187] Version 34.0.1-android-tools
adb D 11-09 15:57:24 43377 43377 adb_trace.cpp:187] Installed as /nix/store/8yfx64gf21f95k2j0qicbgsrksvvns8x-android-tools-34.0.1/bin/adb
adb D 11-09 15:57:24 43377 43377 adb_trace.cpp:187]
adb D 11-09 15:57:24 43377 43377 adb_client.cpp:160] _adb_connect: host:version
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:107] writex: fd=3 len=16 30303063686f73743a76657273696f6e 000chost:version
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:81] readx: fd=3 wanted=4
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:97] readx: fd=3 wanted=4 got=4 4f4b4159 OKAY
adb D 11-09 15:57:24 43377 43377 adb_client.cpp:194] _adb_connect: return fd 3
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:81] readx: fd=3 wanted=4
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:97] readx: fd=3 wanted=4 got=4 30303034 0004
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:81] readx: fd=3 wanted=4
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:97] readx: fd=3 wanted=4 got=4 30303239 0029
List of devices attached
adb D 11-09 15:57:24 43377 43377 adb_client.cpp:393] adb_query: host:devices
adb D 11-09 15:57:24 43377 43377 adb_client.cpp:351] adb_connect: service: host:devices
adb D 11-09 15:57:24 43377 43377 adb_client.cpp:160] _adb_connect: host:devices
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:107] writex: fd=3 len=16 30303063686f73743a64657669636573 000chost:devices
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:81] readx: fd=3 wanted=4
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:97] readx: fd=3 wanted=4 got=4 4f4b4159 OKAY
adb D 11-09 15:57:24 43377 43377 adb_client.cpp:194] _adb_connect: return fd 3
adb D 11-09 15:57:24 43377 43377 adb_client.cpp:369] adb_connect: return fd 3
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:81] readx: fd=3 wanted=4
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:97] readx: fd=3 wanted=4 got=4 30303030 0000
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:81] readx: fd=3 wanted=0
adb D 11-09 15:57:24 43377 43377 adb_io.cpp:97] readx: fd=3 wanted=0 got=0
```
