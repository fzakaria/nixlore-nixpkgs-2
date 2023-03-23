From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `plasmashell -v` segfaults
Date: Thu, 23 Mar 2023 20:37:44 +0000
Message-ID: <220168.c1481863233@nixpkgs.nixlore.dev>
In-Reply-To: <220168@nixpkgs.nixlore.dev>
References: <220168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220168#issuecomment-1481863233
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDE told to report to Qt since the crash happens in QDBusConnection, so here is the issue: https://bugreports.qt.io/browse/QTBUG-112258
To get the debugging symbols working, I modified qtbase to be built in debugging mode in a branch https://github.com/Zahrun/nixpkgs/commit/32039ab4c41c58d38f81368b7a642713ce99e483.
Then, I import this branch in my config and have plasma-workspace build from there.
```nix
let
  plasma-workspace-debug = import (builtins.fetchTarball {
    url = "https://github.com/zahrun/nixpkgs/archive/debug/plasma-workspace.tar.gz";
  }) {};
in
{
  environment.enableDebugInfo = true; # include debug symbols
  nixpkgs.config.packageOverrides = pkgs: {
    plasma-workspace = plasma-workspace-debug.plasma-workspace.overrideAttrs (oldAttrs: {
      separateDebugInfo = true;
    });
  };
  environment.systemPackages = with pkgs; [
    plasma-workspace
    plasma-workspace.debug
  ];
}
```
I have 16 Go of RAM and 16 Go of swap on my machine but that was not enough, the compilation would silently stop after some time so I added 16 additionnal Go of swap to reach 32 Go of swap. The compilation also takes quite some disk space. Make sure to have 30-40 Go free for that. It took 4 hours to compile. Finally I got the nice backtrace:
```
Thread 2 "QDBusConnection" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7ffff0a3c640 (LWP 470584)]
0x00007ffff524b5fa in QObject::disconnect (sender=0x591fa0, signal=signal@entry=0x0, 
    receiver=receiver@entry=0x7fffec001c00, method=method@entry=0x0) at kernel/qobject.cpp:3141
3141    kernel/qobject.cpp: No such file or directory.
(gdb) bt
#0  0x00007ffff524b5fa in QObject::disconnect (sender=0x591fa0, signal=signal@entry=0x0, 
    receiver=receiver@entry=0x7fffec001c00, method=method@entry=0x0) at kernel/qobject.cpp:3141
#1  0x00007ffff5cc4f40 in QObject::disconnect (member=0x0, receiver=0x7fffec001c00, this=<optimized out>)
    at ../../include/QtCore/../../src/corelib/kernel/qobject.h:359
#2  QDBusConnectionPrivate::closeConnection (this=this@entry=0x7fffec001c00) at qdbusintegrator.cpp:1162
#3  0x00007ffff5cb9f40 in QDBusConnectionManager::run (
    this=0x7ffff5d24060 <(anonymous namespace)::Q_QGS__q_manager::innerFunction()::holder>)
    at qdbusconnection.cpp:189
#4  0x00007ffff50b8814 in QThreadPrivate::start (
    arg=0x7ffff5d24060 <(anonymous namespace)::Q_QGS__q_manager::innerFunction()::holder>)
    at thread/qthread_unix.cpp:330
#5  0x00007ffff4888e86 in start_thread (arg=<optimized out>) at pthread_create.c:442
#6  0x00007ffff490fd30 in clone3 () at ../sysdeps/unix/sysv/linux/x86_64/clone3.S:81
```
EDIT: I also tried the option `services.dbus.implementation = "broker";` but even after restarting, the situation is same.
