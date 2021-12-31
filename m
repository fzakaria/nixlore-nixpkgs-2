From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan disabled in chromium: Couldn't open libvulkan.so.1
Date: Fri, 31 Dec 2021 22:15:25 +0000
Message-ID: <150398.c1003458765@nixpkgs.nixlore.dev>
In-Reply-To: <150398@nixpkgs.nixlore.dev>
References: <150398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150398#issuecomment-1003458765
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Below is the strace output if it's any help. Pretty sure just the first ~2 lines are relevant. The first line happens when the browser opens, second line onwards happens after opening `chrome://gpu/` and the browser prints:
```
Warning: Couldn't open libvulkan.so.1
Info: Couldn't load Vulkan
    at LoadVulkan (../../third_party/dawn/src/dawn_native/vulkan/BackendVk.cpp:135)
    at Initialize (../../third_party/dawn/src/dawn_native/vulkan/BackendVk.cpp:139)
[545038:545063:1231/170948.705323:ERROR:chrome_browser_main_extra_parts_metrics.cc(236)] crbug.com/1216328: Checking default browser status ended.
```
(This is with stable, same thing happens with beta too).

 `strace-fe file --timestamps google-chrome-stable | grep libvulkan.so.1`
<pre>
79712:545076 17:09:32 openat(AT_FDCWD, "/nix/store/abmblk7xs49q0xhgkrp9izhab64jqri6-google-chrome-96.0.4664.110/share/google/chrome/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 37
555732:545076 17:09:44 openat(AT_FDCWD, "/nix/store/abmblk7xs49q0xhgkrp9izhab64jqri6-google-chrome-96.0.4664.110/share/google/chrome/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555750:545076 17:09:44 openat(AT_FDCWD, "/nix/store/ldibnigsg44q3wp6v8ikn8kq08lf675c-glib-2.70.1/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555765:545076 17:09:44 openat(AT_FDCWD, "/nix/store/dhzv393zvcipx2n45i9cvfnzyr1c4vdd-fontconfig-2.13.94-lib/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555779:545076 17:09:44 openat(AT_FDCWD, "/nix/store/i7gqvl7s485rn4n8bqa9askbjrvc8s65-freetype-2.11.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555795:545076 17:09:44 openat(AT_FDCWD, "/nix/store/bn7b7cidb9qgs8m8y83nf247j8j3xjsf-pango-1.48.10/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555811:545076 17:09:44 openat(AT_FDCWD, "/nix/store/q42c9s1cbyg5inf8ranys485akhaxh3v-cairo-1.16.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555828:545076 17:09:44 openat(AT_FDCWD, "/nix/store/w259jz35i221vil0jg2dpdw3zda55ai4-libX11-1.7.2/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555843:545076 17:09:44 openat(AT_FDCWD, "/nix/store/bapw025rv11icmn3s63zi41hmhl6zfqh-libXi-1.8/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555862:545076 17:09:44 openat(AT_FDCWD, "/nix/store/zbrzcprzpcby9107v8xkph2wks3mk93r-atk-2.36.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555880:545076 17:09:44 openat(AT_FDCWD, "/nix/store/8lv2629mzqi30mhad5xggxkyvv230gzk-gconf-3.2.6/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555896:545076 17:09:44 openat(AT_FDCWD, "/nix/store/pwl7ygmix3skcz8xqz4pcm620vpr8bd5-nss-3.73/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555910:545076 17:09:44 openat(AT_FDCWD, "/nix/store/5md0fgrd9jir7wdnxla46dfcb15vdsm2-nspr-4.32/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555924:545076 17:09:44 openat(AT_FDCWD, "/nix/store/ah84h5yr0gwyri8j8m5d7axpbvwxvdnc-libXcursor-1.2.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555931:545076 17:09:44 openat(AT_FDCWD, "/nix/store/cfv850gaqmzrs60fpxxkv088zcj74hi3-libXext-1.3.4/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555941:545076 17:09:44 openat(AT_FDCWD, "/nix/store/fgdh05bisfqs9llxvsg4c66ag9l78b58-libXfixes-6.0.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555947:545076 17:09:44 openat(AT_FDCWD, "/nix/store/8cnqnhl6f6gg7558x44nqgimsdixjshn-libXrender-0.9.10/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
555950:545076 17:09:44 openat(AT_FDCWD, "/nix/store/kxs3h7ffg2s061y9s8m00m5c6nbggg6f-libXScrnSaver-1.2.3/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
555952:545076 17:09:44 openat(AT_FDCWD, "/nix/store/lbignzjfjydc4zb1d6qal3sjq7km3pqf-libXcomposite-0.4.5/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
555954:545076 17:09:44 openat(AT_FDCWD, "/nix/store/6cy62r6hnzq5yqjj347p6dwv9pw21ixy-libxcb-1.14/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
555956:545076 17:09:44 openat(AT_FDCWD, "/nix/store/1pj4gnng9ibcbd3cy4002lnyjwv2sjv3-alsa-lib-1.2.5.1/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
555958:545076 17:09:44 openat(AT_FDCWD, "/nix/store/l9s8gcnh687p4cpkj0ic4ym180lpy9an-libXdamage-1.1.5/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
555960:545076 17:09:44 openat(AT_FDCWD, "/nix/store/shjhw9gp0k78abd8mpd6jlgvbk17k2zv-libXtst-1.2.3/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
555962:545076 17:09:44 openat(AT_FDCWD, "/nix/store/nfgwb2xk9jhidd4dh2l5j90kiyq17faa-libXrandr-1.5.2/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
555972:545076 17:09:44 openat(AT_FDCWD, "/nix/store/pb2i4d6q7fai3kiqrw9za8svisyrngh5-libxshmfence-1.3/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555976:545076 17:09:44 openat(AT_FDCWD, "/nix/store/cgg7sv3aa40mksfrm44rfifcgprgd25v-expat-2.4.1/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555987:545076 17:09:44 openat(AT_FDCWD, "/nix/store/zdmma38hz9jjks3dsm8qsmr006lnl0dp-cups-2.3.3op2-lib/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
555994:545076 17:09:44 openat(AT_FDCWD, "/nix/store/kar5138ikha2f91naig24flqssf6mfr2-dbus-1.12.20-lib/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
555997:545076 17:09:44 openat(AT_FDCWD, "/nix/store/6hwhq9szpm65zhcvhfw42gzdlyi7b2rz-gdk-pixbuf-2.42.6/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
556003:545076 17:09:44 openat(AT_FDCWD, "/nix/store/2nkjrh3za68vrw6kf8lxn6nq1dval05v-gcc-10.3.0-lib/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556005:545076 17:09:44 openat(AT_FDCWD, "/nix/store/aqwqh3drn9bf6qrs70wiyrxaawh1wcnz-systemd-249.5/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556009:545076 17:09:44 openat(AT_FDCWD, "/nix/store/iy5g2611yc6y6jzcmpm55bjbskhcydkm-libexif-0.6.23/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556011:545076 17:09:44 openat(AT_FDCWD, "/nix/store/g7y8adgr5fac89kzfx8ddm66253a3idn-pciutils-3.7.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556013:545076 17:09:44 openat(AT_FDCWD, "/nix/store/19x7vr6vqvqcq1fqpdlk01c2gzb5igdm-curl-7.79.1/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556015:545076 17:09:44 openat(AT_FDCWD, "/nix/store/2jd06jm9lfis3knm615wm3idw86wjr3i-util-linux-2.37.2-lib/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556017:545076 17:09:44 openat(AT_FDCWD, "/nix/store/qlxl487zbn873xqmp7gb3if3g250kdx7-flac-1.3.3/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556019:545076 17:09:44 openat(AT_FDCWD, "/nix/store/019a19l65k3qs88wr6fyznk7dj86a6vg-harfbuzz-3.0.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556021:545076 17:09:44 openat(AT_FDCWD, "/nix/store/jvbyjnjh4w8qg7izfq4x5d2wy9lv9461-icu4c-70.1/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556023:545076 17:09:44 openat(AT_FDCWD, "/nix/store/f76ccq4s20agzdz3m5fdmrs23r249fzr-libpng-apng-1.6.37/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556025:545076 17:09:44 openat(AT_FDCWD, "/nix/store/ani3r9bxx7il7zn54miylbxdn4lb2si5-libopus-1.3.1/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556027:545076 17:09:44 openat(AT_FDCWD, "/nix/store/ap050qq8w9xnpaijzhh4njhqarilam9c-snappy-1.1.9/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556029:545076 17:09:44 openat(AT_FDCWD, "/nix/store/86dp2ryfg8akpa9r3ylqd3fpdhqhzmxa-speech-dispatcher-0.10.2/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556031:545076 17:09:44 openat(AT_FDCWD, "/nix/store/ckqhvpa7mg8181pfhd4gb1k834npjm89-bzip2-1.0.6.0.2/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556033:545076 17:09:44 openat(AT_FDCWD, "/nix/store/90v7y17p3s4mqlx8hmd75y5acsq3x9pl-libcap-2.49-lib/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556035:545076 17:09:44 openat(AT_FDCWD, "/nix/store/qk4xw57jvy68ca2aikj1gzbpxg9rigi1-at-spi2-atk-2.38.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556037:545076 17:09:44 openat(AT_FDCWD, "/nix/store/b8s1yzzi7s1wpy5j5jqhhv5cw2vhdjxh-at-spi2-core-2.42.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556039:545076 17:09:44 openat(AT_FDCWD, "/nix/store/mypff9f5vvf41wrjz76dialpsj2k3wq6-libkrb5-1.18/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556041:545076 17:09:44 openat(AT_FDCWD, "/nix/store/4xgbyn6sv265gv86rmjgfypmlhh2rvj8-libdrm-2.4.108/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556043:545076 17:09:44 openat(AT_FDCWD, "/nix/store/csxbwm4sr4swzk7qidp0x3lhlsqg6vw6-mesa-21.2.6/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556045:545076 17:09:44 openat(AT_FDCWD, "/nix/store/wwcpra73jl6hgqxl908k1b0810pd6wv4-libxkbcommon-1.3.1/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556047:545076 17:09:44 openat(AT_FDCWD, "/nix/store/njzhva8b2idhdfzaqr09kq4wfdlddxki-pipewire-0.3.40-lib/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556049:545076 17:09:44 openat(AT_FDCWD, "/nix/store/7h5p0sd7acqvsw4jj4jygncmsq6sdcsq-wayland-1.19.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556051:545076 17:09:44 openat(AT_FDCWD, "/nix/store/a1b3p02cm1gsy16jwlgg00x9k3kp182r-libpulseaudio-14.2/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556053:545076 17:09:44 openat(AT_FDCWD, "/nix/store/pcs9vp9pcc2vqzvpjddqf7ifv951j323-libva-2.13.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556055:545076 17:09:44 openat(AT_FDCWD, "/nix/store/9a417mnzmkz7nbdq3kqpa5520qlggxga-vulkan-loader-1.2.189.1/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556057:545076 17:09:44 openat(AT_FDCWD, "/nix/store/5fpv8x3f6yzw0aqrslv3q126xx48lbn7-gtk+3-3.24.30/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556059:545076 17:09:44 openat(AT_FDCWD, "/nix/store/pwl7ygmix3skcz8xqz4pcm620vpr8bd5-nss-3.73/lib64/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556061:545076 17:09:44 openat(AT_FDCWD, "/nix/store/2nkjrh3za68vrw6kf8lxn6nq1dval05v-gcc-10.3.0-lib/lib64/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556063:545076 17:09:44 openat(AT_FDCWD, "/nix/store/xnqj2w9szfw5mfwylhlavgxkiv9rslmg-sane-config/lib/sane/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556065:545076 17:09:44 openat(AT_FDCWD, "/nix/store/ldibnigsg44q3wp6v8ikn8kq08lf675c-glib-2.70.1/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556067:545076 17:09:44 openat(AT_FDCWD, "/nix/store/bn7b7cidb9qgs8m8y83nf247j8j3xjsf-pango-1.48.10/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556069:545076 17:09:44 openat(AT_FDCWD, "/nix/store/q42c9s1cbyg5inf8ranys485akhaxh3v-cairo-1.16.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556071:545076 17:09:44 openat(AT_FDCWD, "/nix/store/w259jz35i221vil0jg2dpdw3zda55ai4-libX11-1.7.2/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556073:545076 17:09:44 openat(AT_FDCWD, "/nix/store/zbrzcprzpcby9107v8xkph2wks3mk93r-atk-2.36.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556075:545076 17:09:44 openat(AT_FDCWD, "/nix/store/pwl7ygmix3skcz8xqz4pcm620vpr8bd5-nss-3.73/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556077:545076 17:09:44 openat(AT_FDCWD, "/nix/store/5md0fgrd9jir7wdnxla46dfcb15vdsm2-nspr-4.32/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556080:545076 17:09:44 openat(AT_FDCWD, "/nix/store/cfv850gaqmzrs60fpxxkv088zcj74hi3-libXext-1.3.4/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556085:545076 17:09:44 openat(AT_FDCWD, "/nix/store/fgdh05bisfqs9llxvsg4c66ag9l78b58-libXfixes-6.0.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556088:545076 17:09:44 openat(AT_FDCWD, "/nix/store/lbignzjfjydc4zb1d6qal3sjq7km3pqf-libXcomposite-0.4.5/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
556095:545076 17:09:44 openat(AT_FDCWD, "/nix/store/6cy62r6hnzq5yqjj347p6dwv9pw21ixy-libxcb-1.14/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
556103:545076 17:09:44 openat(AT_FDCWD, "/nix/store/1pj4gnng9ibcbd3cy4002lnyjwv2sjv3-alsa-lib-1.2.5.1/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556107:545076 17:09:44 openat(AT_FDCWD, "/nix/store/l9s8gcnh687p4cpkj0ic4ym180lpy9an-libXdamage-1.1.5/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
556114:545076 17:09:44 openat(AT_FDCWD, "/nix/store/nfgwb2xk9jhidd4dh2l5j90kiyq17faa-libXrandr-1.5.2/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556116:545076 17:09:44 openat(AT_FDCWD, "/nix/store/cgg7sv3aa40mksfrm44rfifcgprgd25v-expat-2.4.1/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = 257
556120:545076 17:09:44 openat(AT_FDCWD, "/nix/store/zdmma38hz9jjks3dsm8qsmr006lnl0dp-cups-2.3.3op2-lib/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
556131:545076 17:09:44 openat(AT_FDCWD, "/nix/store/kar5138ikha2f91naig24flqssf6mfr2-dbus-1.12.20-lib/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
556149:545076 17:09:44 openat(AT_FDCWD, "/nix/store/2nkjrh3za68vrw6kf8lxn6nq1dval05v-gcc-10.3.0-lib/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
556169:545076 17:09:44 openat(AT_FDCWD, "/nix/store/qk4xw57jvy68ca2aikj1gzbpxg9rigi1-at-spi2-atk-2.38.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
556188:545076 17:09:44 openat(AT_FDCWD, "/nix/store/b8s1yzzi7s1wpy5j5jqhhv5cw2vhdjxh-at-spi2-core-2.42.0/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
556208:545076 17:09:44 openat(AT_FDCWD, "/nix/store/4xgbyn6sv265gv86rmjgfypmlhh2rvj8-libdrm-2.4.108/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
556228:545076 17:09:44 openat(AT_FDCWD, "/nix/store/csxbwm4sr4swzk7qidp0x3lhlsqg6vw6-mesa-21.2.6/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
556259:545076 17:09:44 openat(AT_FDCWD, "/nix/store/wwcpra73jl6hgqxl908k1b0810pd6wv4-libxkbcommon-1.3.1/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
556282:545076 17:09:44 openat(AT_FDCWD, "/nix/store/563528481rvhc5kxwipjmg6rqrl95mdx-glibc-2.33-56/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC <unfinished ...>
</pre>
