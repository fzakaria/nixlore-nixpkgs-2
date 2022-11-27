From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix filelight
Date: Sun, 27 Nov 2022 14:17:31 +0000
Message-ID: <202990.c1328256782@nixpkgs.nixlore.dev>
In-Reply-To: <202990@nixpkgs.nixlore.dev>
References: <202990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202990#issuecomment-1328256782
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backtrace is the following (ish, getting gdb working with qt/kde things is taking a lot of time). The error when doing a dev build is line 109 and 110 when it's not. https://invent.kde.org/utilities/filelight/-/blob/v22.08.3/src/mainContext.cpp#L108-110.
```GDB
#0  0x00007f5cf5cf4bc7 in __pthread_kill_implementation () from /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6
#1  0x00007f5cf5ca7b46 in raise () from /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6
#2  0x00007f5cf5c924b5 in abort () from /nix/store/4nlgxhb09sdr51nc9hdm8az5b08vzkgx-glibc-2.35-163/lib/libc.so.6
#3  0x00007f5cf62276ab in qt_message_fatal (message=<synthetic pointer>..., context=...) at global/qlogging.cpp:1914
#4  QMessageLogger::fatal (this=this@entry=0x7ffd70ac8568, msg=msg@entry=0x7f5cf651b110 "ASSERT: \"%s\" in file %s, line %d") at global/qlogging.cpp:893
#5  0x00007f5cf62265be in qt_assert (assertion=assertion@entry=0x43c141 "object", file=file@entry=0x43bf30 "/build/filelight-22.08.3/src/mainContext.cpp", line=line@entry=109) at global/qglobal.cpp:3366
#6  0x0000000000413571 in Filelight::MainContext::setupActions (this=0x7ffd70ac8ab0, engine=0x22cdb40) at /build/filelight-22.08.3/src/mainContext.cpp:109
#7  0x0000000000432b33 in Filelight::MainContext::MainContext (this=this@entry=0x7ffd70ac8ab0, parent=parent@entry=0x0) at /build/filelight-22.08.3/src/mainContext.cpp:56
#8  0x000000000041404f in main (argc=<optimized out>, argv=<optimized out>) at /build/filelight-22.08.3/src/main.cpp:76
```
From the source perhaps something in this QQmlComponent creation finds a fallback on your system but not for mine when it crashes. (object ends up as null post the call to create)
```c++
QQmlComponent component(engine, QUrl(QStringLiteral("qrc:/ui/Action.qml")));
QObject *object = component.create();
```
