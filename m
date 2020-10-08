From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 0.8.4 -> 0.8.5
Date: Thu, 08 Oct 2020 15:48:22 +0000
Message-ID: <99965.c705659395@nixpkgs.nixlore.dev>
In-Reply-To: <99965@nixpkgs.nixlore.dev>
References: <99965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99965#issuecomment-705659395
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bareos` could not be built but it's marked as `broken` anyway.

`virtmanager-qt` doesn't build as well, but I doubt that this is due to ZFS.  Here is the log output:
```
builder for '/nix/store/ic3yq25h21k6g8dqjywyshayqj4hrgcl-virt-manager-qt-0.71.95.drv' failed with exit code 2; last 10 log lines:
  [  2%] Building CXX object CMakeFiles/qt5-remote-viewer.dir/src/vm_viewer/main.cpp.o
  In file included from /build/source/src/vm_viewer/krdc_vnc_qtonly/Machine_View.h:28,
                   from /build/source/src/vm_viewer/vnc/vnc_viewer_only.h:5,
                   from /build/source/src/vm_viewer/main.cpp:6:
  /build/source/src/vm_viewer/krdc_vnc_qtonly/vncview.h:64:24: error: 'DotCursorState' has not been declared
     64 |     void showDotCursor(DotCursorState state);
        |                        ^~~~~~~~~~~~~~
  make[2]: *** [CMakeFiles/qt5-remote-viewer.dir/build.make:352: CMakeFiles/qt5-remote-viewer.dir/src/vm_viewer/main.cpp.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:97: CMakeFiles/qt5-remote-viewer.dir/all] Error 2
  make: *** [Makefile:149: all] Error 2
builder for '/nix/store/dxvp2gg10bvdhcas6c22jvl94ky7pr1f-bareos-17.2.7.drv' failed with exit code 2; last 10 log lines:
    550 |       if (glfs_ftruncate(m_gfd, 0) != 0) {
        |                                  ^
  In file included from ../backends/gfapi_device.h:31,
                   from gfapi_device.c:34:
  /nix/store/7icjj170dwglm9hc6h4j60hflk2vkkwi-glusterfs-7.6/include/glusterfs/api/glfs.h:768:1: note: declared here
    768 | glfs_ftruncate(glfs_fd_t *fd, off_t length, struct glfs_stat *prestat,
        | ^~~~~~~~~~~~~~
  make[1]: *** [Makefile:217: gfapi_device.lo] Error 1
  make[1]: Leaving directory '/build/bareos-17.2.7-src/src/stored/backends'
  make: *** [GNUmakefile:167: src/stored/backends] Error 2
```
