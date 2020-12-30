From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] KDE Applications 20.08.3
Date: Wed, 30 Dec 2020 11:57:19 +0000
Message-ID: <107622.c752476759@nixpkgs.nixlore.dev>
In-Reply-To: <107622@nixpkgs.nixlore.dev>
References: <107622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107622#issuecomment-752476759
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to build my system today on nixpkgs-unstable but calendarsupport fails to build, do you know if this problem is fixed with the patch for Qt 5.15.2 that you provided in this PR @ttuegel?
I'm getting the following error for reference:
```
builder for '/nix/store/dxmv0l2icv4kslgnl03hmdr1v8a599dl-calendarsupport.drv' failed with exit code 2; last 10 log lines:
    148 |         printer.setOrientation(QPrinter::Portrait);
        |                 ^~~~~~~~~~~~~~
        |                 Orientation
  /build/calendarsupport-20.08.2/src/printing/calprinter.cpp:151:17: error: 'class QPrinter' has no member named 'setOrientation'; did you mean 'Orientation'?
    151 |         printer.setOrientation(QPrinter::Landscape);
        |                 ^~~~~~~~~~~~~~
        |                 Orientation
  make[2]: *** [src/CMakeFiles/KF5CalendarSupport.dir/build.make:405: src/CMakeFiles/KF5CalendarSupport.dir/printing/calprinter.cpp.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:284: src/CMakeFiles/KF5CalendarSupport.dir/all] Error 2
  make: *** [Makefile:149: all] Error 2
```
Seems to be a Qt error so that's why I'm asking this ;)

I saw that this was not merged into master but into staging (and now it's on staging next). Do you know approximately when staging-next might be merged into master @ttuegel? I know that even after this, in can take a while to be available in nixpkgs-unstable but it can give me a rough idea nevertheless ^^
