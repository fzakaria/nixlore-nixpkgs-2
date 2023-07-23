From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: 4.17.7 -> 4.18.5
Date: Sun, 23 Jul 2023 18:10:38 +0000
Message-ID: <244505.c1646919541@nixpkgs.nixlore.dev>
In-Reply-To: <244505@nixpkgs.nixlore.dev>
References: <244505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244505#issuecomment-1646919541
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into it and ceph seems to break during some option generation script...
```
[  2%] Generating osd.yaml
CMake Error at configure_file.cmake:1 (configure_file):
  No such file or directory


make[2]: *** [src/common/options/CMakeFiles/common-options-objs.dir/build.make:193: src/common/options/osd.yaml] Error 1
make[2]: *** Deleting file 'src/common/options/osd.yaml'
make[1]: *** [CMakeFiles/Makefile2:2750: src/common/options/CMakeFiles/common-options-objs.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
Leading to missing headers
```
[  4%] Building CXX object src/msg/CMakeFiles/common-msg-objs.dir/Connection.cc.o
<command-line>: warning: "_FORTIFY_SOURCE" redefined
<command-line>: note: this is the location of the previous definition
<command-line>: warning: "_FORTIFY_SOURCE" redefined
<command-line>: note: this is the location of the previous definition
In file included from /build/ceph-17.2.5/src/common/config_values.h:59,
                 from /build/ceph-17.2.5/src/common/config.h:27,
                 from /build/ceph-17.2.5/src/common/config_proxy.h:6,
                 from /build/ceph-17.2.5/src/common/ceph_context.h:41,
                 from /build/ceph-17.2.5/src/common/dout.h:29,
                 from /build/ceph-17.2.5/src/include/Context.h:19,
                 from /build/ceph-17.2.5/src/msg/Message.h:24,
                 from /build/ceph-17.2.5/src/msg/DispatchQueue.cc:15:
/build/ceph-17.2.5/src/common/options/legacy_config_opts.h:7:10: fatal error: osd_legacy_options.h: No such file or directory
    7 | #include "osd_legacy_options.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~
```
I am a bit of a loss, I cannot find any references to samba or ZFS (userspace) within this part of ceph. Also there seems like ceph has been green for a while so it should be a regression from updating samba...
