From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `plasmashell -v` segfaults
Date: Tue, 21 Mar 2023 23:11:09 +0000
Message-ID: <220168.c1478712622@nixpkgs.nixlore.dev>
In-Reply-To: <220168@nixpkgs.nixlore.dev>
References: <220168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220168#issuecomment-1478712622
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I have
```
  environment.enableDebugInfo = true; # include debug symbols
  nixpkgs.config.packageOverrides = pkgs: {
    plasma-workspace = pkgs.plasma-workspace.overrideAttrs (oldAttrs: {
      separateDebugInfo = true;
    });
     qt5debug = pkgs.libsForQt5.qt5.qtbase.overrideAttrs (oldAttrs: {
       separateDebugInfo = true;
     });
  };
  environment.systemPackages = with pkgs; [
    qt5debug.debug
    plasma-workspace.debug
  ];
```
The symbols are correctly generated at `/nix/store/3n2d7xhjrf1v9w4mz60bq26d922q79ps-qtbase-5.15.7-debug/lib/debug` but gdb seems to ignore them, whether I tell it `set debug-file-directory /nix/store/3n2d7xhjrf1v9w4mz60bq26d922q79ps-qtbase-5.15.7-debug/lib/debug` or set `NIX_DEBUG_INFO_DIRS=/nix/store/3n2d7xhjrf1v9w4mz60bq26d922q79ps-qtbase-5.15.7-debug/lib/debug`

It still persists in giving 
```
Thread 2 "QDBusConnection" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7ffff076c640 (LWP 1600026)]
0x00007ffff53bdc6c in QObject::disconnect(QObject const*, char const*, QObject const*, char const*) () from /nix/store/mcg2zb0kvb8vqlipmnyc0yyklmasg202-qtbase-5.15.7/lib/libQt5Core.so.5
(gdb) bt
#0  0x00007ffff53bdc6c in QObject::disconnect(QObject const*, char const*, QObject const*, char const*) ()
   from /nix/store/mcg2zb0kvb8vqlipmnyc0yyklmasg202-qtbase-5.15.7/lib/libQt5Core.so.5
#1  0x00007ffff5d14608 in ?? () from /nix/store/mcg2zb0kvb8vqlipmnyc0yyklmasg202-qtbase-5.15.7/lib/libQt5DBus.so.5
#2  0x00007ffff5d06568 in ?? () from /nix/store/mcg2zb0kvb8vqlipmnyc0yyklmasg202-qtbase-5.15.7/lib/libQt5DBus.so.5
#3  0x00007ffff5199e41 in ?? () from /nix/store/mcg2zb0kvb8vqlipmnyc0yyklmasg202-qtbase-5.15.7/lib/libQt5Core.so.5
#4  0x00007ffff4c33e86 in start_thread ()
   from /nix/store/2j8jqmnd9l7plihhf713yf291c9vyqjm-glibc-2.35-224/lib/libc.so.6
#5  0x00007ffff4cbad70 in clone3 () from /nix/store/2j8jqmnd9l7plihhf713yf291c9vyqjm-glibc-2.35-224/lib/libc.so.6
```
