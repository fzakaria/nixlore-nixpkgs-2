From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ipu6 webcam support
Date: Thu, 26 Jan 2023 23:03:10 +0000
Message-ID: <212799.c1405786893@nixpkgs.nixlore.dev>
In-Reply-To: <212799@nixpkgs.nixlore.dev>
References: <212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212799#issuecomment-1405786893
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > /nix/store/pj1hnyxhcsw1krmhnbb9rjvqssbzliw8-bash-5.2-p15/bin/bash ../../libtool  --tag=CXX   --mode=link g++  -g -O2 -fPIE -fPIC -D_FORTIFY_SOURCE=2 -Wformat -Wformat-security -Wl,-z,relro -Wl,-z,now -version-info 1:0:0  -o libgsticamerainterface-1.0.la -rpath /nix/store/h2p5v5s0jf2xkrypsv7rxcs47fw5km64-icamerasrc-20221209/lib libgsticamerainterface_1.0_la-gstcamera3ainterface.lo libgsticamerainterface_1.0_la-gstcameraispinterface.lo libgsticamerainterface_1.0_la-gstcameradewarpinginterface.lo libgsticamerainterface_1.0_la-gstcamerawfovinterface.lo -L/nix/store/librhg1f9zg03nmm9bf066vvlmqdsflq-gstreamer-1.20.3/lib -L/nix/store/i4dqcpppyyq5yqcvw95mv5s11yfyy8pf-glib-2.74.3/lib -lgstbase-1.0 -lgstcontroller-1.0 -lgstreamer-1.0 -lgobject-2.0 -lglib-2.0 -LREFIX/lib -lcamhal
       > ../../libtool: line 7756: cd: REFIX/lib: No such file or directory
       > libtool:   error: cannot determine absolute directory name of 'REFIX/lib'
       > make[3]: *** [Makefile:499: libgsticamerainterface-1.0.la] Error 1
```

This looks like the libcamhal (`ipu6-camera-hal`) pkgconfig file is screwed up, but it isn't as far as I can tell.

```
prefix=/nix/store/2vr5faw6s8lk33za75x90w2291i6kb34-ipu6-camera-hal-unstable-2023-01-09
exec_prefix=$PREFIX
libdir=$PREFIX/lib
includedir=$PREFIX/include/libcamhal

Name: libcamhal
Description: Camera HAL Library
URL:
Version: 
Libs: -L${libdir} -lcamhal
Cflags: -I${includedir} -I${includedir}/api -I${includedir}/utils
```
