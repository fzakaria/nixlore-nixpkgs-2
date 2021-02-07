From: "PixelyIon" <PixelyIon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio's debugger is broken (android-studio-canary)
Date: Sun, 07 Feb 2021 23:03:57 +0000
Message-ID: <112266.c774784545@nixpkgs.nixlore.dev>
In-Reply-To: <112266@nixpkgs.nixlore.dev>
References: <112266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112266#issuecomment-774784545
X-GitHub-Login: PixelyIon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones and I have further looked into the bug, we landed on an issue #103648 which presented a similar bug. We attempted to apply the solution they found by exporting `ALLOW_NINJA_ENV=true` to the FSH environment. As expected, this didn't work as the LLDB debugger isn't invoked via [ninja](https://ninja-build.org/).

It did provide introspection into why the issue might be caused, Android Studio overriding the `LD_LINKER_PATH` provided to the `LLDBFrontend`. We tested this by creating an executable which prints out all environment variables and swapping out `LLDBFrontend` with it.

#### Environment
```bash
# Android Studio LLDBFrontend
LD_LIBRARY_PATH=/nix/store/lam2yvqbrjgyv5m2b8rpb4vrcv0h4ns4-android-studio-canary-2020.3.1.4-unwrapped/bin/lldb/lib64

## Contents of .../bin/lldb/lib64
* libc++abi.so.1
* libc++.so.1
* libedit.so.0
* liblldb.so.11git
* libpython3.8.so.1.0
* libxml2.so.2.9.10

# Android Studio Terminal
LD_LIBRARY_PATH=/nix/store/vfpv3gf49b1dkx040sg78bd9dc7ry9ra-fontconfig-2.13.92-lib/lib:/nix/store/j8fc8jjjqqh0sxnlvfbh6dbv6nclibb9-freetype-2.10.4/lib:/nix/store/c3y8m27dkr1vs608m11v3x67chwl9za6-libXext-1.3.4/lib:/nix/store/x6rj990ml286l2scndyr099n9g3s4nim-libXi-1.7.10/lib:/nix/store/pvzavsnwns0xy54kmmf83na3vffd0p61-libXrender-0.9.10/lib:/nix/store/ssjl4gaqwmnhn9qrbqrgd606pj1y73ny-libXtst-1.2.3/lib:/nix/store/jpf7r0zvv7a8xlk6330g0qcnimwxqc7l-gcc-10.2.0-lib/lib:/nix/store/xgrmppnlwngw0inr6w4ca8ihfca3phqa-gcc-10.2.0-lib/lib:/nix/store/pvy77kjmkvcjfjhsva65cgi7v6hc1262-zlib-1.2.11/lib:/nix/store/vxqs8cxz9k8nwg5268yd19zs4l09b7g2-zlib-1.2.11/lib:/nix/store/lkqina68qfpyarin9krqq6j7rnmdb9fn-libXrandr-1.5.2/lib:/nix/store/g02m7hwaxlii7y3pq2ayav29jhbd0nb9-alsa-lib-1.2.4/lib:/nix/store/1cp11km3f68pwfry9fp2wx7pwl4kfnmr-dbus-1.12.20-lib/lib:/nix/store/h2l7m2hxg18r5gwkywxkxhmd64889lz8-expat-2.2.10/lib:/nix/store/8bsm1k11b153n3vcnj4kw3x87rmpxxk9-libpulseaudio-14.0/lib:/nix/store/ff2abkrx8vfdlvmj4d1ababgylvy487i-util-linux-2.36.1/lib:/nix/store/wjz5m03hzggpzjvb5i4vxffrjlh3z66n-libX11-1.7.0/lib:/nix/store/zlqk1wz6lfgkjqrb85daxsfpnszqm38i-libxcb-1.14/lib:/nix/store/r5yckz9j5a4lssxxs2a3gjbxrdxijj84-libXcomposite-0.4.5/lib:/nix/store/5b05mkc7vl8djjd2c1q285c1sdgjyld2-libXcursor-1.2.0/lib:/nix/store/9g2f3i81zdaw8x8kasmblihc0iyzwfvv-libXdamage-1.1.5/lib:/nix/store/iyl13mvabrj2gpfa5ch6gb5lsc7p289m-libXfixes-5.0.3/lib:/nix/store/7bar2wr0mak3y107q5jmjcdphbbbpnc7-libGL-1.3.2/lib:/nix/store/bsh0kk8yv9y84ww8nf1mglasrcislzbn-nspr-4.29/lib:/nix/store/990q0rqj5qs7jrfqgamfzpfiq0ck8x6d-nss-3.60/lib:/nix/store/zhd4gciw3fqa8pgr9x33k6zzansr1ckw-systemd-247.2/lib:/nix/store/irmsn9wlhaacmrqydjgqhdlwji2r31vm-gtk+-2.24.32/lib:/nix/store/7lhzw1xshqlhyjz2g7lgzgz28kwccqr9-gnome-vfs-2.24.4/lib:/nix/store/xlgi1m9s42syv76l0kzqf9mcxxdvkb73-glib-2.66.4/lib:/nix/store/3n8d35rqi0q8x5nkjm9gm7if4fjr5hal-gconf-3.2.6/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/usr/lib:/usr/lib32:/run/current-system/sw/lib/pipewire

# Outside FSH
LD_LIBRARY_PATH=/run/current-system/sw/lib/pipewire
```

This essentially confirms our theory regarding it and explains why the linker behavior is mostly consistent for `LLDBFrontend` and outside FSH. This essentially proves that FSH is not at fault and sheds some light on Android Studio's odd behavior here, the `LD_LINKER_PATH` it sets does not have the required libraries to run `LLDBFrontend`. 

As we've diagnosed the issue to be the lack of the required libraries in `LD_LIBRARY_PATH`, a clear solution is to use a wrapper to fix-up the `LD_LINKER_PATH` that `LLDBFrontend` receives.
