From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gpsd: 3.16 -> 3.21
Date: Fri, 04 Dec 2020 07:12:05 +0000
Message-ID: <105835.c738611594@nixpkgs.nixlore.dev>
In-Reply-To: <105835@nixpkgs.nixlore.dev>
References: <105835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105835#issuecomment-738611594
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

direwolf, foxtrotgps, and qlandkartegt are not broken on master.

  direwold
<pre>
builder for '/nix/store/1y58a9a8m4i8jzr9n2jsgd21kkj8lg2p-direwolf-1.5.drv' failed with exit code 2; last 10 log lines:
    260 |    if (gps_read (&gpsdata) == -1) {
        |        ^~~~~~~~
  In file included from dwgpsd.c:55:
  /nix/store/fcnx80lpa1hnjvcxwjwwxxfz59d2ivki-gpsd-3.21/include/gps.h:2440:12: note: declared here
   2440 | extern int gps_read(struct gps_data_t *, char *message, int message_len);
        |            ^~~~~~~~
  dwgpsd.c:316:15: error: 'struct gps_data_t' has no member named 'status'
    316 |    if (gpsdata.status >= STATUS_FIX && gpsdata.fix.mode >= MODE_2D) {
        |               ^
  make: *** [<builtin>: dwgpsd.o] Error 1
  </pre>

  foxtrotgps
<pre>
builder for '/nix/store/q80haq2vrc2sga6r8qwxqvwyw7w41c6d-foxtrotgps-1.2.2.drv' failed with exit code 2; last 10 log lines:
    756 |   gpsdata->fix.time = libgps_gpsdata.fix.time;
        |                       ^~~~~~~~~~~~~~
  gps_functions.c:761:35: error: 'struct gps_data_t' has no member named 'status'
    761 |   gpsdata->valid = (libgps_gpsdata.status != STATUS_NO_FIX);
        |                                   ^
  make[2]: *** [Makefile:541: gps_functions.o] Error 1
  make[2]: Leaving directory '/build/foxtrotgps-1.2.2/src'
  make[1]: *** [Makefile:506: all-recursive] Error 1
  make[1]: Leaving directory '/build/foxtrotgps-1.2.2'
  make: *** [Makefile:417: all] Error 2
  </pre>

  qlandkartegt
<pre>
builder for '/nix/store/d1a8l7yl6i5b59bkdn28l2zszhnb65gx-qlandkartegt-1.8.1.drv' failed with exit code 2; last 10 log lines:
                   from /nix/store/kl8s4d6ybm8bjwxxz6j2d9zmrgv0zqq2-qtbase-5.14.2-dev/include/QtCore/qobject.h:49,
                   from /nix/store/kl8s4d6ybm8bjwxxz6j2d9zmrgv0zqq2-qtbase-5.14.2-dev/include/QtWidgets/qwidget.h:45,
                   from /nix/store/kl8s4d6ybm8bjwxxz6j2d9zmrgv0zqq2-qtbase-5.14.2-dev/include/QtWidgets/QWidget:1,
                   from /build/qlandkartegt-1.8.1/src/CGeoDB.h:21,
                   from /build/qlandkartegt-1.8.1/src/CGeoDB.cpp:19:
  /nix/store/kl8s4d6ybm8bjwxxz6j2d9zmrgv0zqq2-qtbase-5.14.2-dev/include/QtCore/qalgorithms.h:181:46: note: declared here
    181 | QT_DEPRECATED_X("Use std::sort") inline void qSort(RandomAccessIterator start, RandomAccessIterator end, LessThan lessThan)
        |                                              ^~~~~
  make[1]: *** [CMakeFiles/Makefile2:576: src/CMakeFiles/qlandkartegt.dir/all] Error 2
  make: *** [Makefile:171: all] Error 2
  </pre>
