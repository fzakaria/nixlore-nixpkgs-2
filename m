From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Mon, 17 Jul 2023 14:49:31 +0000
Message-ID: <238101.c1638305612@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1638305612
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's like the previous time, the JS errors were red herrings, and symptoms of the earlier failure.
> 
> I would hazard a guess that this is the actual cause?
> 
> ```
> /nix/store/fac4mci5szyhvjwziqln1c8z4lyzc0z2-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: wrong ELF class: ELFCLASS64
> Failed to load module: /nix/store/fac4mci5szyhvjwziqln1c8z4lyzc0z2-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
> ```
@samueldr  This seems to be an impurity. It vanishes on my system if I use `nix-shell --pure -p steam --command steam` instead. And it does not fix the crash.

For me the root cause seems to be in `~/.local/share/Steam/ubuntu12_32/gldriverquery`. At least `coredumpctl` reports a segmentation fault for the time of the steam crash. However the stack is empty or unrecoverable, so I will need to investigate further what causes this crash. But given the name it is not far fetch that this is a library that initializes the OpenGL context.

So this might be a duplicate of #234839, so please check your coredumpctl database if in doubt.

```
$ coredumpctl debug 64223
           PID: 64223 (gldriverquery)
           UID: 1000 (florian)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Mon 2023-07-17 16:42:00 CEST (14min ago)
  Command Line: /home/florian/.local/share/Steam/ubuntu12_32/../ubuntu12_32/gldriverquery
    Executable: /home/florian/.local/share/Steam/ubuntu12_32/gldriverquery
 Control Group: /user.slice/user-1000.slice/session-2.scope
          Unit: session-2.scope
         Slice: user-1000.slice
       Session: 2
     Owner UID: 1000 (florian)
       Boot ID: xxxx
    Machine ID: xxx
      Hostname: fawkes
       Storage: /var/lib/systemd/coredump/core.gldriverquery.1000.xxx.64223.1689604920000000.zst (present)
  Size on Disk: 2.0M
       Message: Process 64223 (gldriverquery) of user 1000 dumped core.
                
                Module /nix/store/3gxzaxslqa0b8daf6z2n9q5f0syyg2iv-gcc-12.3.0-lib/lib/libstdc++.so.6.0.30 without build-id.
                Module /nix/store/rvp2sl6m2i02nnds3d8c6qqxsyb58har-libdrm-2.4.115/lib/libdrm_nouveau.so.2.0.0 without build-id.
                Module /nix/store/rvp2sl6m2i02nnds3d8c6qqxsyb58har-libdrm-2.4.115/lib/libdrm_amdgpu.so.1.0.0 without build-id.
                Module /nix/store/059cgjv5dn8c26vmzshc67jps6ydjl76-libelf-0.8.13/lib/libelf.so.0.8.13 without build-id.
                Module /nix/store/rvp2sl6m2i02nnds3d8c6qqxsyb58har-libdrm-2.4.115/lib/libdrm_radeon.so.1.0.1 without build-id.
                Module /nix/store/08wksi9sizlmjsw65qzadc8qfpglv2wk-zlib-1.2.13/lib/libz.so.1.2.13 without build-id.
                Module /nix/store/hr3s74sdy5fxccc0i8h11s20mml8l0cv-gcc-12.3.0-libgcc/lib/libgcc_s.so.1 without build-id.
                Module /nix/store/mvs1j26yjz15ngh9h94aabj2616br1wi-libxshmfence-1.3/lib/libxshmfence.so.1.0.0 without build-id.
                Module /nix/store/a1s3wwl920y782fkzpdbw9lnl47wnypk-libxcb-1.14/lib/libxcb-sync.so.1.0.0 without build-id.
                Module /nix/store/a1s3wwl920y782fkzpdbw9lnl47wnypk-libxcb-1.14/lib/libxcb-present.so.0.0.0 without build-id.
                Module /nix/store/a1s3wwl920y782fkzpdbw9lnl47wnypk-libxcb-1.14/lib/libxcb-dri3.so.0.0.0 without build-id.
                Module /nix/store/rvp2sl6m2i02nnds3d8c6qqxsyb58har-libdrm-2.4.115/lib/libdrm.so.2.4.0 without build-id.
                Module /nix/store/a1s3wwl920y782fkzpdbw9lnl47wnypk-libxcb-1.14/lib/libxcb-xfixes.so.0.0.0 without build-id.
                Module /nix/store/a1s3wwl920y782fkzpdbw9lnl47wnypk-libxcb-1.14/lib/libxcb-randr.so.0.1.0 without build-id.
                Module /nix/store/a1s3wwl920y782fkzpdbw9lnl47wnypk-libxcb-1.14/lib/libxcb-dri2.so.0.0.0 without build-id.
                Module /nix/store/3mhb0mx8w8jyjljabywfhwcmnvn20935-libX11-1.8.4/lib/libX11-xcb.so.1.0.0 without build-id.
                Module /nix/store/2lbxhcsbz43ywcbdyl47s8aihxds6zpx-expat-2.5.0/lib/libexpat.so.1.8.10 without build-id.
                Module /nix/store/k8czbc0b4j3vg1k7pbkbdcb8y7d3hsm1-libglvnd-1.6.0/lib/libEGL.so.1.1.0 without build-id.
                Module /nix/store/k8czbc0b4j3vg1k7pbkbdcb8y7d3hsm1-libglvnd-1.6.0/lib/libGLdispatch.so.0.0.0 without build-id.
                Module /nix/store/k8czbc0b4j3vg1k7pbkbdcb8y7d3hsm1-libglvnd-1.6.0/lib/libGLX.so.0.0.0 without build-id.
                Module /nix/store/k8czbc0b4j3vg1k7pbkbdcb8y7d3hsm1-libglvnd-1.6.0/lib/libGL.so.1.7.0 without build-id.
                Module /nix/store/6hd9gsmz5fw48b1ryvqd445z00px666n-libxkbcommon-1.5.0/lib/libxkbcommon.so.0.0.0 without build-id.
                Module /nix/store/2j99z7hk0a1p1l8wjs4ll8pwvm3jg2mz-libgpg-error-1.47/lib/libgpg-error.so.0.34.0 without build-id.
                Module /nix/store/ykm2814i2ra8jwsblw67qpls66dv2ybm-libgcrypt-1.10.2/lib/libgcrypt.so.20.4.2 without build-id.
                Module /nix/store/3b1kvypbar8nfnni4b949y3i6b34698n-libcap-2.69-lib/lib/libcap.so.2.69 without build-id.
                Module /nix/store/410cjrblagp3kbzlfwn6qxxn5m663jg5-systemd-253.3/lib/libsystemd.so.0.36.0 without build-id.
                Module /nix/store/aggw665npzgcfrnp0srmm7lyy5hya57z-dbus-1.14.6-lib/lib/libdbus-1.so.3.32.2 without build-id.
                Module /nix/store/cs1p4byq52xaqvnf912bjlpc4cxmll6m-libXrender-0.9.10/lib/libXrender.so.1.3.0 without build-id.
                Module /nix/store/a1s3wwl920y782fkzpdbw9lnl47wnypk-libxcb-1.14/lib/libxcb.so.1.1.0 without build-id.
                Module /nix/store/x1pfvif5cxbfxy6mj2lzhr1c2vinb7s7-libXrandr-1.5.2/lib/libXrandr.so.2.2.0 without build-id.
                Module /nix/store/vv7g4d53wqh86di4i877n36w8w33y649-libXi-1.8/lib/libXi.so.6.1.0 without build-id.
                Module /nix/store/3mhb0mx8w8jyjljabywfhwcmnvn20935-libX11-1.8.4/lib/libX11.so.6.4.0 without build-id.
                Module /nix/store/zbsxdxs1zccp2dn3qd11h5bi7y1awhly-SDL2-2.26.5/lib/libSDL2-2.0.so.0.2600.5 without build-id.
                Module /nix/store/zr88kdbgs2ldcjvmddqpbb6lc125daci-libXScrnSaver-1.2.3/lib/libXss.so.1.0.0 without build-id.
                Module /nix/store/yfjklw2l07rhwjxlk872r8yg14kd1yq0-libXfixes-6.0.0/lib/libXfixes.so.3.1.0 without build-id.
                Module /nix/store/102kdpmi4nbrkqkbzvwmr1g42izw2j0c-libXcursor-1.2.0/lib/libXcursor.so.1.0.2 without build-id.
                Module /nix/store/k3ddh0qfwzj5rr0kfb1c0041fy5lj5kr-libXext-1.3.4/lib/libXext.so.6.4.0 without build-id.
                Module libncursesw.so.6 without build-id.
                Module libsensors.so.5 without build-id.
                Module libdecor-0.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module liblz4.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Stack trace of thread 64223:
                #0  0x0000000000000000 n/a (n/a + 0x0)
                ELF object binary architecture: Intel 80386
