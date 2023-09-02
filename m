From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 02 Sep 2023 12:32:46 +0000
Message-ID: <225743.c1703820865@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1703820865
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have regressed, maybe with the 6.5 Kernel update.

```
hardware.ipu6 = {
    enable = true;
    platform = "ipu6ep";
};
```

Now fails to build with:

```
/build/source/drivers/media/pci/intel/ipu6/../ipu-psys.c: In function 'ipu_psys_get_userpages':
/build/source/drivers/media/pci/intel/ipu6/../ipu-psys.c:214:22: error: too many arguments to function 'get_user_pages'
  214 |                 nr = get_user_pages(start & PAGE_MASK, npages,
      |                      ^~~~~~~~~~~~~~
In file included from /nix/store/wiwjdq2z5r01iw00836j79rama4497vg-linux-6.5-dev/lib/modules/6.5.0/source/include/linux/scatterlist.h:8,
                 from /nix/store/wiwjdq2z5r01iw00836j79rama4497vg-linux-6.5-dev/lib/modules/6.5.0/source/include/linux/dma-buf.h:19,
                 from /build/source/drivers/media/pci/intel/ipu6/../ipu-psys.c:7:
/nix/store/wiwjdq2z5r01iw00836j79rama4497vg-linux-6.5-dev/lib/modules/6.5.0/source/include/linux/mm.h:2430:6: note: declared here
 2430 | long get_user_pages(unsigned long start, unsigned long nr_pages,
      |      ^~~~~~~~~~~~~~
[ 81%] Building CXX object CMakeFiles/camhal_static.dir/src/v4l2/V4l2DeviceFactory.cpp.o
[ 82%] Building CXX object CMakeFiles/camhal_static.dir/src/v4l2/SysCall.cpp.o
[ 83%] Building CXX object CMakeFiles/camhal_static.dir/src/v4l2/NodeInfo.cpp.o
  LD [M]  /build/source/ljca.o
make[5]: *** [/nix/store/wiwjdq2z5r01iw00836j79rama4497vg-linux-6.5-dev/lib/modules/6.5.0/source/scripts/Makefile.build:243: /build/source/drivers/media/pci/intel/ipu6/../ipu-psys.o] Error 1
make[5]: *** Waiting for unfinished jobs....
[ 84%] Building CXX object CMakeFiles/camhal_static.dir/modules/v4l2/v4l2_device.cc.o
  LD [M]  /build/source/mei-vsc.o
```

Edit: Ah, this might be https://github.com/NixOS/nixpkgs/pull/252221. Taking a look there now.
