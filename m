From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 24 Apr 2022 05:16:26 +0000
Message-ID: <161788.c1107712362@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1107712362
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Screenshot_nixos-2_2022-04-24_01:06:56](https://user-images.githubusercontent.com/20145996/164957579-26a09b45-0a3e-4272-aa87-0f97a626cb3b.png)
![Screenshot_nixos-2_2022-04-24_00:54:08](https://user-images.githubusercontent.com/20145996/164957581-27eb1e99-dd8c-47d6-8b5d-abe998818dd8.png)

Made a lot of the suggested changes, as well as went through all the code again and made some general improvements. You can see all the desktop environment descriptions here: [packagechooser.conf](https://github.com/NixOS/calamares-nixos-extensions/blob/calamares/config/modules/packagechooser.conf). If you have any suggestions for changes, please let me know and I'll update it. Functionality-wise, not much has changed, but overall should be more stable and more informative to the user.

The gnome ISO is uploading. Unfortunately after rebasing to the newest commit on master, the plasma5 iso does not build, even the non-calamares version on the master branch. ~~If you have any ideas on how to fix this, or what broke, help is appreciated.~~
```
/build/libkdcraw-21.12.3/src/kdcraw.cpp:360:24: error: 'struct libraw_output_params_t' has no member named 'shot_select'
  360 |     raw.imgdata.params.shot_select = shotSelect;
      |                        ^~~~~~~~~~~
make[2]: *** [src/CMakeFiles/KDcraw.dir/build.make:90: src/CMakeFiles/KDcraw.dir/kdcraw.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:153: src/CMakeFiles/KDcraw.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/dsqyhbhg77kv16aq7f340qymhbsrwdy7-libkdcraw-21.12.3.drv' failed with exit code 2;
       last 10 log lines:
       >   151 |     RawDecodingSettings& operator=(const RawDecodingSettings& prm);
       >       |                          ^~~~~~~~
       > /build/libkdcraw-21.12.3/src/kdcraw.cpp: In member function 'bool KDcrawIface::KDcraw::extractRAWData(const QString&, QByteArray&, KDcrawIface::DcrawInfoContainer&, unsigned int)':
       > /build/libkdcraw-21.12.3/src/kdcraw.cpp:360:24: error: 'struct libraw_output_params_t' has no member named 'shot_select'
       >   360 |     raw.imgdata.params.shot_select = shotSelect;
       >       |                        ^~~~~~~~~~~
       > make[2]: *** [src/CMakeFiles/KDcraw.dir/build.make:90: src/CMakeFiles/KDcraw.dir/kdcraw.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:153: src/CMakeFiles/KDcraw.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/dsqyhbhg77kv16aq7f340qymhbsrwdy7-libkdcraw-21.12.3.drv'.
```

To reproduce
```bash
git clone https://github.com/NixOS/nixpkgs/
nix-build ./nixpkgs -A libsForQt5.libkdcraw
```
~~Edit: Seems like https://github.com/NixOS/nixpkgs/commit/3c0f57e36ed0cf9947281e3b31f1bebb7ce5d4a1 is the culprit~~
Edit2: Fixed!
