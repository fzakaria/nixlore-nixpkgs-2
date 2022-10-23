From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-tools fails to build on master
Date: Sun, 23 Oct 2022 21:09:19 +0000
Message-ID: <197430.c1288201817@nixpkgs.nixlore.dev>
In-Reply-To: <197430@nixpkgs.nixlore.dev>
References: <197430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197430#issuecomment-1288201817
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
In file included from /build/android-tools-31.0.3p1/vendor/adb/client/usb_linux.cpp:28:
/nix/store/s0bilv45smda8ys10rdwawbks8ma3j3y-linux-headers-6.0/include/linux/usbdevice_fs.h:134:41: error: flexible array member 'usbdevfs_urb::iso_frame_desc' not at end of 'struct usb_handle'
  134 |         struct usbdevfs_iso_packet_desc iso_frame_desc[];
      |                                         ^~~~~~~~~~~~~~
/build/android-tools-31.0.3p1/vendor/adb/client/usb_linux.cpp:76:18: note: next member 'usbdevfs_urb usb_handle::urb_out' declared here
   76 |     usbdevfs_urb urb_out;
      |                  ^~~~~~~
/build/android-tools-31.0.3p1/vendor/adb/client/usb_linux.cpp:61:8: note: in the definition of 'struct usb_handle'
   61 | struct usb_handle {
      |        ^~~~~~~~~~
[ 18%] Building C object vendor/CMakeFiles/libsepol.dir/selinux/libsepol/src/debug.c.o
[ 18%] Building C object vendor/CMakeFiles/libsepol.dir/selinux/libsepol/src/ebitmap.c.o
[ 18%] Building C object vendor/CMakeFiles/libsepol.dir/selinux/libsepol/src/expand.c.o
make[2]: *** [vendor/CMakeFiles/libadb.dir/build.make:318: vendor/CMakeFiles/libadb.dir/adb/client/usb_linux.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:439: vendor/CMakeFiles/libadb.dir/all] Error 2
```
