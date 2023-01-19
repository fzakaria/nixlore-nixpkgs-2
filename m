From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: remove GTK_IM_MODULE_FILE prefix and add glib to buildInputs to fix input-method not works
Date: Thu, 19 Jan 2023 14:07:35 +0000
Message-ID: <211190.c1397035400@nixpkgs.nixlore.dev>
In-Reply-To: <211190@nixpkgs.nixlore.dev>
References: <211190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211190#issuecomment-1397035400
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > qq: remove GTK_IM_MODULE_FILE prefix and add glib to buildInputs to fix input-method not works
> 
> Newbie question: A combination of #210732 and #211190 sounds like a no-op to me, I imagine glib is already something propagated by e.g. gtk3, how can explicitly adding glib solves _any_ problem? Or is #210865 not a packaging issue at all, according to the [docs](https://nixos.org/manual/nixos/stable/index.html#module-services-input-methods-troubleshooting) you mentioned? (I don't use QQ for a while and I haven't tried to reproduce the original issue yet).
> Or do I have to not exclude objdump when running diffoscope to inspect the changes? It took too much time to run.
> 
> ```
> --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571
> +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571
> │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/bin
> ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/bin
> │ │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/bin/qq
> │ ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/bin/qq
> │ │ @@ -21,13 +21,13 @@
> │ │  XDG_DATA_DIRS=${XDG_DATA_DIRS:+':'$XDG_DATA_DIRS':'}
> │ │  XDG_DATA_DIRS=${XDG_DATA_DIRS/':''/nix/store/y1aclp0z9mqpbw206d4ljvwmmq28068g-gtk+3-3.24.35/share/gsettings-schemas/gtk+3-3.24.35'':'/':'}
> │ │  XDG_DATA_DIRS='/nix/store/y1aclp0z9mqpbw206d4ljvwmmq28068g-gtk+3-3.24.35/share/gsettings-schemas/gtk+3-3.24.35'$XDG_DATA_DIRS
> │ │  XDG_DATA_DIRS=${XDG_DATA_DIRS#':'}
> │ │  XDG_DATA_DIRS=${XDG_DATA_DIRS%':'}
> │ │  export XDG_DATA_DIRS
> │ │  XDG_DATA_DIRS=${XDG_DATA_DIRS:+':'$XDG_DATA_DIRS':'}
> │ │ +XDG_DATA_DIRS=${XDG_DATA_DIRS/':''/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/share'':'/':'}
> │ │ +XDG_DATA_DIRS='/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/share'$XDG_DATA_DIRS
> │ │ -XDG_DATA_DIRS=${XDG_DATA_DIRS/':''/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/share'':'/':'}
> │ │ -XDG_DATA_DIRS='/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/share'$XDG_DATA_DIRS
> │ │  XDG_DATA_DIRS=${XDG_DATA_DIRS#':'}
> │ │  XDG_DATA_DIRS=${XDG_DATA_DIRS%':'}
> │ │  export XDG_DATA_DIRS
> │ │ +exec -a "$0" "/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/bin/.qq-wrapped"  "$@" 
> │ │ -exec -a "$0" "/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/bin/.qq-wrapped"  "$@" 
> │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt
> ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt
> │ │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ
> │ ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ
> │ │ │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/qq
> │ │ ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/qq
> │ │ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
> │ │ │ ├── readelf --wide --dynamic {}
> │ │ │ │ @@ -1,11 +1,11 @@
> │ │ │ │  
> │ │ │ │  Dynamic section at offset 0x92118d0 contains 62 entries:
> │ │ │ │    Tag        Type                         Name/Value
> │ │ │ │ - 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/cgjjaqvxpq1z1a9bnxjvszjzvm93razf-systemd-252.4/lib:/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ:/nix/store/i4dqcpppyyq5yqcvw95mv5s11yfyy8pf-glib-2.74.3/lib:/nix/store/lqjc99dg8gimid8cig6l1wzv903cm5dh-nss-3.79.2/lib:/nix/store/1jglg3n4x1kb0zmrb4k6pwqbhmccw1vp-nspr-4.35/lib:/nix/store/qwn7q1scja4kbgdfrdjxyccz7ll03ig5-at-spi2-core-2.46.0/lib:/nix/store/qyhj6wv5kpw66kvjkj77yf1d3lxy1iqi-cups-2.4.2-lib/lib:/nix/store/p91pnkakzavwhayi5ckl7lgsc4539bil-dbus-1.14.4-lib/lib:/nix/store/d56npl57ddkdxzr2fgm9kjfwyk6qahjw-libdrm-2.4.114/lib:/nix/store/y1aclp0z9mqpbw206d4ljvwmmq28068g-gtk+3-3.24.35/lib:/nix/store/x96fmh5ydff1yh2x3sl44dd6bwp0ncap-pango-1.50.12/lib:/nix/store/rqa3gvj23srnjmiydwhwqw9z7qk1rjlq-cairo-1.16.0/lib:/nix/store/n9gpxija91il5a35fsrki4bmnsxz20kw-libX11-1.8.1/lib:/nix/store/ji3rp5qqkns8dvmy3kciv3094rg9v3hj-libXcomposite-0.4.5/lib:/nix/store/c5r38wlsd3drzyqj6vliwsvk4fb94514-libXdamage-1.1.5/lib:/nix/store/lhx1vfbm2cdd57585rmi3i2v45wd9nrh-libXext-1.3.4/lib:/nix/store/d7s3jh8zyqh4xynm3rzwki21041srg5p-libXfixes-6.0.0/lib:/nix/store/58fxsn9sciascl6l4847b0w6s58sr83m-libXrandr-1.5.2/lib:/nix/store/cjym3wccwa1jmgnb392pyvyh5jly6qkd-mesa-22.3.3/lib:/nix/store/q5n1f03cdjj76a5kcpldajkjczdjl3jy-expat-2.5.0/lib:/nix/store/7279wl3i1d4yd2xlrmalkgjq75q1q1br-libxcb-1.14/lib:/nix/store/b02dwrvcdsfy4n2vr0gkkl5i8jqrl4j9-libxkbcommon-1.4.1/lib:/nix/store/lqhd4llg23329avsg095j48wh640gqrr-alsa-lib-1.2.7.2/lib]
> │ │ │ │ + 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/cgjjaqvxpq1z1a9bnxjvszjzvm93razf-systemd-252.4/lib:/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ:/nix/store/i4dqcpppyyq5yqcvw95mv5s11yfyy8pf-glib-2.74.3/lib:/nix/store/lqjc99dg8gimid8cig6l1wzv903cm5dh-nss-3.79.2/lib:/nix/store/1jglg3n4x1kb0zmrb4k6pwqbhmccw1vp-nspr-4.35/lib:/nix/store/qwn7q1scja4kbgdfrdjxyccz7ll03ig5-at-spi2-core-2.46.0/lib:/nix/store/qyhj6wv5kpw66kvjkj77yf1d3lxy1iqi-cups-2.4.2-lib/lib:/nix/store/p91pnkakzavwhayi5ckl7lgsc4539bil-dbus-1.14.4-lib/lib:/nix/store/d56npl57ddkdxzr2fgm9kjfwyk6qahjw-libdrm-2.4.114/lib:/nix/store/y1aclp0z9mqpbw206d4ljvwmmq28068g-gtk+3-3.24.35/lib:/nix/store/x96fmh5ydff1yh2x3sl44dd6bwp0ncap-pango-1.50.12/lib:/nix/store/rqa3gvj23srnjmiydwhwqw9z7qk1rjlq-cairo-1.16.0/lib:/nix/store/n9gpxija91il5a35fsrki4bmnsxz20kw-libX11-1.8.1/lib:/nix/store/ji3rp5qqkns8dvmy3kciv3094rg9v3hj-libXcomposite-0.4.5/lib:/nix/store/c5r38wlsd3drzyqj6vliwsvk4fb94514-libXdamage-1.1.5/lib:/nix/store/lhx1vfbm2cdd57585rmi3i2v45wd9nrh-libXext-1.3.4/lib:/nix/store/d7s3jh8zyqh4xynm3rzwki21041srg5p-libXfixes-6.0.0/lib:/nix/store/58fxsn9sciascl6l4847b0w6s58sr83m-libXrandr-1.5.2/lib:/nix/store/cjym3wccwa1jmgnb392pyvyh5jly6qkd-mesa-22.3.3/lib:/nix/store/q5n1f03cdjj76a5kcpldajkjczdjl3jy-expat-2.5.0/lib:/nix/store/7279wl3i1d4yd2xlrmalkgjq75q1q1br-libxcb-1.14/lib:/nix/store/b02dwrvcdsfy4n2vr0gkkl5i8jqrl4j9-libxkbcommon-1.4.1/lib:/nix/store/lqhd4llg23329avsg095j48wh640gqrr-alsa-lib-1.2.7.2/lib]
> │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libffmpeg.so]
> │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libdl.so.2]
> │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
> │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libglib-2.0.so.0]
> │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libgobject-2.0.so.0]
> │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libgio-2.0.so.0]
> │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libnss3.so]
> │ │ │ ├── strings --all --bytes=8 {}
> │ │ │ │ @@ -601435,8 +601435,8 @@
> │ │ │ │  libXfixes.so.3
> │ │ │ │  libXrandr.so.2
> │ │ │ │  libgbm.so.1
> │ │ │ │  libexpat.so.1
> │ │ │ │  libxcb.so.1
> │ │ │ │  libxkbcommon.so.0
> │ │ │ │  libatspi.so.0
> │ │ │ │ -/nix/store/cgjjaqvxpq1z1a9bnxjvszjzvm93razf-systemd-252.4/lib:/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ:/nix/store/i4dqcpppyyq5yqcvw95mv5s11yfyy8pf-glib-2.74.3/lib:/nix/store/lqjc99dg8gimid8cig6l1wzv903cm5dh-nss-3.79.2/lib:/nix/store/1jglg3n4x1kb0zmrb4k6pwqbhmccw1vp-nspr-4.35/lib:/nix/store/qwn7q1scja4kbgdfrdjxyccz7ll03ig5-at-spi2-core-2.46.0/lib:/nix/store/qyhj6wv5kpw66kvjkj77yf1d3lxy1iqi-cups-2.4.2-lib/lib:/nix/store/p91pnkakzavwhayi5ckl7lgsc4539bil-dbus-1.14.4-lib/lib:/nix/store/d56npl57ddkdxzr2fgm9kjfwyk6qahjw-libdrm-2.4.114/lib:/nix/store/y1aclp0z9mqpbw206d4ljvwmmq28068g-gtk+3-3.24.35/lib:/nix/store/x96fmh5ydff1yh2x3sl44dd6bwp0ncap-pango-1.50.12/lib:/nix/store/rqa3gvj23srnjmiydwhwqw9z7qk1rjlq-cairo-1.16.0/lib:/nix/store/n9gpxija91il5a35fsrki4bmnsxz20kw-libX11-1.8.1/lib:/nix/store/ji3rp5qqkns8dvmy3kciv3094rg9v3hj-libXcomposite-0.4.5/lib:/nix/store/c5r38wlsd3drzyqj6vliwsvk4fb94514-libXdamage-1.1.5/lib:/nix/store/lhx1vfbm2cdd57585rmi3i2v45wd9nrh-libXext-1.3.4/lib:/nix/store/d7s3jh8zyqh4xynm3rzwki21041srg5p-libXfixes-6.0.0/lib:/nix/store/58fxsn9sciascl6l4847b0w6s58sr83m-libXrandr-1.5.2/lib:/nix/store/cjym3wccwa1jmgnb392pyvyh5jly6qkd-mesa-22.3.3/lib:/nix/store/q5n1f03cdjj76a5kcpldajkjczdjl3jy-expat-2.5.0/lib:/nix/store/7279wl3i1d4yd2xlrmalkgjq75q1q1br-libxcb-1.14/lib:/nix/store/b02dwrvcdsfy4n2vr0gkkl5i8jqrl4j9-libxkbcommon-1.4.1/lib:/nix/store/lqhd4llg23329avsg095j48wh640gqrr-alsa-lib-1.2.7.2/lib
> │ │ │ │ +/nix/store/cgjjaqvxpq1z1a9bnxjvszjzvm93razf-systemd-252.4/lib:/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ:/nix/store/i4dqcpppyyq5yqcvw95mv5s11yfyy8pf-glib-2.74.3/lib:/nix/store/lqjc99dg8gimid8cig6l1wzv903cm5dh-nss-3.79.2/lib:/nix/store/1jglg3n4x1kb0zmrb4k6pwqbhmccw1vp-nspr-4.35/lib:/nix/store/qwn7q1scja4kbgdfrdjxyccz7ll03ig5-at-spi2-core-2.46.0/lib:/nix/store/qyhj6wv5kpw66kvjkj77yf1d3lxy1iqi-cups-2.4.2-lib/lib:/nix/store/p91pnkakzavwhayi5ckl7lgsc4539bil-dbus-1.14.4-lib/lib:/nix/store/d56npl57ddkdxzr2fgm9kjfwyk6qahjw-libdrm-2.4.114/lib:/nix/store/y1aclp0z9mqpbw206d4ljvwmmq28068g-gtk+3-3.24.35/lib:/nix/store/x96fmh5ydff1yh2x3sl44dd6bwp0ncap-pango-1.50.12/lib:/nix/store/rqa3gvj23srnjmiydwhwqw9z7qk1rjlq-cairo-1.16.0/lib:/nix/store/n9gpxija91il5a35fsrki4bmnsxz20kw-libX11-1.8.1/lib:/nix/store/ji3rp5qqkns8dvmy3kciv3094rg9v3hj-libXcomposite-0.4.5/lib:/nix/store/c5r38wlsd3drzyqj6vliwsvk4fb94514-libXdamage-1.1.5/lib:/nix/store/lhx1vfbm2cdd57585rmi3i2v45wd9nrh-libXext-1.3.4/lib:/nix/store/d7s3jh8zyqh4xynm3rzwki21041srg5p-libXfixes-6.0.0/lib:/nix/store/58fxsn9sciascl6l4847b0w6s58sr83m-libXrandr-1.5.2/lib:/nix/store/cjym3wccwa1jmgnb392pyvyh5jly6qkd-mesa-22.3.3/lib:/nix/store/q5n1f03cdjj76a5kcpldajkjczdjl3jy-expat-2.5.0/lib:/nix/store/7279wl3i1d4yd2xlrmalkgjq75q1q1br-libxcb-1.14/lib:/nix/store/b02dwrvcdsfy4n2vr0gkkl5i8jqrl4j9-libxkbcommon-1.4.1/lib:/nix/store/lqhd4llg23329avsg095j48wh640gqrr-alsa-lib-1.2.7.2/lib
> │ │ │ ├── readelf --wide --decompress --hex-dump=.dynstr {}
> │ │ │ │ @@ -64934,17 +64934,17 @@
> │ │ │ │    0x09546a30 742e736f 2e31006c 69627863 622e736f t.so.1.libxcb.so
> │ │ │ │    0x09546a40 2e31006c 6962786b 62636f6d 6d6f6e2e .1.libxkbcommon.
> │ │ │ │    0x09546a50 736f2e30 006c6962 61747370 692e736f so.0.libatspi.so
> │ │ │ │    0x09546a60 2e30002f 6e69782f 73746f72 652f6367 .0./nix/store/cg
> │ │ │ │    0x09546a70 6a6a6171 76787071 317a3161 39626e78 jjaqvxpq1z1a9bnx
> │ │ │ │    0x09546a80 6a76737a 6a7a766d 39337261 7a662d73 jvszjzvm93razf-s
> │ │ │ │    0x09546a90 79737465 6d642d32 35322e34 2f6c6962 ystemd-252.4/lib
> │ │ │ │ -  0x09546aa0 3a2f6e69 782f7374 6f72652f 30303264 :/nix/store/002d
> │ │ │ │ -  0x09546ab0 67376832 6d623266 36387067 6d6b3368 g7h2mb2f68pgmk3h
> │ │ │ │ -  0x09546ac0 6e687336 67687938 62716861 2d71712d nhs6ghy8bqha-qq-
> │ │ │ │ +  0x09546aa0 3a2f6e69 782f7374 6f72652f 6a323078 :/nix/store/j20x
> │ │ │ │ +  0x09546ab0 31327236 6e663976 626e3869 696d3277 12r6nf9vbn8iim2w
> │ │ │ │ +  0x09546ac0 38326773 32616e62 6b6a3271 2d71712d 82gs2anbkj2q-qq-
> │ │ │ │    0x09546ad0 332e302e 302d3537 312f6f70 742f5151 3.0.0-571/opt/QQ
> │ │ │ │    0x09546ae0 3a2f6e69 782f7374 6f72652f 69346471 :/nix/store/i4dq
> │ │ │ │    0x09546af0 63707070 79797135 79716376 7739356d cpppyyq5yqcvw95m
> │ │ │ │    0x09546b00 76357331 31796679 79387066 2d676c69 v5s11yfyy8pf-gli
> │ │ │ │    0x09546b10 622d322e 37342e33 2f6c6962 3a2f6e69 b-2.74.3/lib:/ni
> │ │ │ │    0x09546b20 782f7374 6f72652f 6c716a63 39396467 x/store/lqjc99dg
> │ │ │ │    0x09546b30 3867696d 69643863 6967366c 31777a76 8gimid8cig6l1wzv
> │ │ │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources
> │ │ ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources
> │ │ │ │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app
> │ │ │ ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app
> │ │ │ │ │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app/libbugly.so
> │ │ │ │ ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app/libbugly.so
> │ │ │ │ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
> │ │ │ │ │ ├── readelf --wide --dynamic {}
> │ │ │ │ │ │ @@ -8,15 +8,15 @@
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libdl.so.2]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [ld-linux-x86-64.so.2]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
> │ │ │ │ │ │   0x000000000000000e (SONAME)             Library soname: [libbugly.so]
> │ │ │ │ │ │ - 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app:/nix/store/5x3yh3mn6lqhjshbn7l5rjj8kcavk0qw-libkrb5-1.20.1/lib]
> │ │ │ │ │ │ + 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app:/nix/store/5x3yh3mn6lqhjshbn7l5rjj8kcavk0qw-libkrb5-1.20.1/lib]
> │ │ │ │ │ │   0x000000000000000c (INIT)               0xa7000
> │ │ │ │ │ │   0x000000000000000d (FINI)               0x216524
> │ │ │ │ │ │   0x0000000000000019 (INIT_ARRAY)         0x280c80
> │ │ │ │ │ │   0x000000000000001b (INIT_ARRAYSZ)       184 (bytes)
> │ │ │ │ │ │   0x000000000000001a (FINI_ARRAY)         0x280d38
> │ │ │ │ │ │   0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
> │ │ │ │ │ │   0x000000006ffffef5 (GNU_HASH)           0x2e38c0
> │ │ │ │ │ ├── strings --all --bytes=8 {}
> │ │ │ │ │ │ @@ -18460,12 +18460,12 @@
> │ │ │ │ │ │  GLIBC_2.14
> │ │ │ │ │ │  GLIBC_2.4
> │ │ │ │ │ │  GLIBC_2.3.4
> │ │ │ │ │ │  GLIBC_2.7
> │ │ │ │ │ │  GLIBC_2.17
> │ │ │ │ │ │  GLIBC_2.3.2
> │ │ │ │ │ │  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
> │ │ │ │ │ │ -/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app:/nix/store/5x3yh3mn6lqhjshbn7l5rjj8kcavk0qw-libkrb5-1.20.1/lib
> │ │ │ │ │ │ +/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app:/nix/store/5x3yh3mn6lqhjshbn7l5rjj8kcavk0qw-libkrb5-1.20.1/lib
> │ │ │ │ │ │  'H"(0X((
> │ │ │ │ │ │  {`~;HyB~[
> │ │ │ │ │ │  ]Ec_>l8~o
> │ │ │ │ │ │  &"y	{u@>
> │ │ │ │ │ ├── readelf --wide --decompress --hex-dump=.dynstr {}
> │ │ │ │ │ │ @@ -19583,17 +19583,17 @@
> │ │ │ │ │ │    0x002e37c0 58585858 58585800 58585858 58585858 XXXXXXX.XXXXXXXX
> │ │ │ │ │ │    0x002e37d0 58585858 58585858 58585858 58585858 XXXXXXXXXXXXXXXX
> │ │ │ │ │ │    0x002e37e0 58585858 58585858 58585858 58585858 XXXXXXXXXXXXXXXX
> │ │ │ │ │ │    0x002e37f0 58585858 58585858 58585858 58585858 XXXXXXXXXXXXXXXX
> │ │ │ │ │ │    0x002e3800 58585858 58585858 58585858 58585858 XXXXXXXXXXXXXXXX
> │ │ │ │ │ │    0x002e3810 58585858 58585858 58585858 58585858 XXXXXXXXXXXXXXXX
> │ │ │ │ │ │    0x002e3820 58585858 58585858 58585800 2f6e6978 XXXXXXXXXXX./nix
> │ │ │ │ │ │ -  0x002e3830 2f73746f 72652f30 30326467 3768326d /store/002dg7h2m
> │ │ │ │ │ │ -  0x002e3840 62326636 3870676d 6b33686e 68733667 b2f68pgmk3hnhs6g
> │ │ │ │ │ │ -  0x002e3850 68793862 7168612d 71712d33 2e302e30 hy8bqha-qq-3.0.0
> │ │ │ │ │ │ +  0x002e3830 2f73746f 72652f6a 32307831 3272366e /store/j20x12r6n
> │ │ │ │ │ │ +  0x002e3840 66397662 6e386969 6d327738 32677332 f9vbn8iim2w82gs2
> │ │ │ │ │ │ +  0x002e3850 616e626b 6a32712d 71712d33 2e302e30 anbkj2q-qq-3.0.0
> │ │ │ │ │ │    0x002e3860 2d353731 2f6f7074 2f51512f 7265736f -571/opt/QQ/reso
> │ │ │ │ │ │    0x002e3870 75726365 732f6170 703a2f6e 69782f73 urces/app:/nix/s
> │ │ │ │ │ │    0x002e3880 746f7265 2f357833 7968336d 6e366c71 tore/5x3yh3mn6lq
> │ │ │ │ │ │    0x002e3890 686a7368 626e376c 35726a6a 386b6361 hjshbn7l5rjj8kca
> │ │ │ │ │ │    0x002e38a0 766b3071 772d6c69 626b7262 352d312e vk0qw-libkrb5-1.
> │ │ │ │ │ │    0x002e38b0 32302e31 2f6c6962 00                20.1/lib.
> │ │ │ │ │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app/libunwind-x86_64.so.8
> │ │ │ │ ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app/libunwind-x86_64.so.8
> │ │ │ │ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
> │ │ │ │ │ ├── readelf --wide --dynamic {}
> │ │ │ │ │ │ @@ -3,15 +3,15 @@
> │ │ │ │ │ │    Tag        Type                         Name/Value
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libunwind.so.8]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libz.so.1]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [ld-linux-x86-64.so.2]
> │ │ │ │ │ │   0x000000000000000e (SONAME)             Library soname: [libunwind-x86_64.so.8]
> │ │ │ │ │ │ - 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app:/nix/store/04c0b1rmi9r6k9sl69a4gw3mhp3b5q2n-zlib-1.2.13/lib]
> │ │ │ │ │ │ + 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app:/nix/store/04c0b1rmi9r6k9sl69a4gw3mhp3b5q2n-zlib-1.2.13/lib]
> │ │ │ │ │ │   0x000000006ffffef5 (GNU_HASH)           0x205f8
> │ │ │ │ │ │   0x0000000000000005 (STRTAB)             0x20000
> │ │ │ │ │ │   0x0000000000000006 (SYMTAB)             0x390
> │ │ │ │ │ │   0x000000000000000a (STRSZ)              1528 (bytes)
> │ │ │ │ │ │   0x000000000000000b (SYMENT)             24 (bytes)
> │ │ │ │ │ │   0x0000000000000003 (PLTGOT)             0x15000
> │ │ │ │ │ │   0x0000000000000002 (PLTRELSZ)           1272 (bytes)
> │ │ │ │ │ ├── strings --all --bytes=8 {}
> │ │ │ │ │ │ @@ -2654,8 +2654,8 @@
> │ │ │ │ │ │  ld-linux-x86-64.so.2
> │ │ │ │ │ │  libunwind-x86_64.so.8
> │ │ │ │ │ │  GLIBC_2.3
> │ │ │ │ │ │  GLIBC_2.9
> │ │ │ │ │ │  GLIBC_2.14
> │ │ │ │ │ │  GLIBC_2.2.5
> │ │ │ │ │ │  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
> │ │ │ │ │ │ -/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app:/nix/store/04c0b1rmi9r6k9sl69a4gw3mhp3b5q2n-zlib-1.2.13/lib
> │ │ │ │ │ │ +/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app:/nix/store/04c0b1rmi9r6k9sl69a4gw3mhp3b5q2n-zlib-1.2.13/lib
> │ │ │ │ │ ├── readelf --wide --decompress --hex-dump=.dynstr {}
> │ │ │ │ │ │ @@ -83,17 +83,17 @@
> │ │ │ │ │ │    0x00020500 4c494243 5f322e33 00474c49 42435f32 LIBC_2.3.GLIBC_2
> │ │ │ │ │ │    0x00020510 2e390047 4c494243 5f322e31 3400474c .9.GLIBC_2.14.GL
> │ │ │ │ │ │    0x00020520 4942435f 322e322e 35005858 58585858 IBC_2.2.5.XXXXXX
> │ │ │ │ │ │    0x00020530 58005858 58585858 58585858 58585858 X.XXXXXXXXXXXXXX
> │ │ │ │ │ │    0x00020540 58585858 58585858 58585858 58585858 XXXXXXXXXXXXXXXX
> │ │ │ │ │ │    0x00020550 58585858 58585858 58585858 58585858 XXXXXXXXXXXXXXXX
> │ │ │ │ │ │    0x00020560 58585858 58585858 58585858 58002f6e XXXXXXXXXXXXX./n
> │ │ │ │ │ │ -  0x00020570 69782f73 746f7265 2f303032 64673768 ix/store/002dg7h
> │ │ │ │ │ │ -  0x00020580 326d6232 66363870 676d6b33 686e6873 2mb2f68pgmk3hnhs
> │ │ │ │ │ │ -  0x00020590 36676879 38627168 612d7171 2d332e30 6ghy8bqha-qq-3.0
> │ │ │ │ │ │ +  0x00020570 69782f73 746f7265 2f6a3230 78313272 ix/store/j20x12r
> │ │ │ │ │ │ +  0x00020580 366e6639 76626e38 69696d32 77383267 6nf9vbn8iim2w82g
> │ │ │ │ │ │ +  0x00020590 7332616e 626b6a32 712d7171 2d332e30 s2anbkj2q-qq-3.0
> │ │ │ │ │ │    0x000205a0 2e302d35 37312f6f 70742f51 512f7265 .0-571/opt/QQ/re
> │ │ │ │ │ │    0x000205b0 736f7572 6365732f 6170703a 2f6e6978 sources/app:/nix
> │ │ │ │ │ │    0x000205c0 2f73746f 72652f30 34633062 31726d69 /store/04c0b1rmi
> │ │ │ │ │ │    0x000205d0 3972366b 39736c36 39613467 77336d68 9r6k9sl69a4gw3mh
> │ │ │ │ │ │    0x000205e0 70336235 71326e2d 7a6c6962 2d312e32 p3b5q2n-zlib-1.2
> │ │ │ │ │ │    0x000205f0 2e31332f 6c696200                   .13/lib.
> │ │ │ │ │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app/sharp-linux-x64.node
> │ │ │ │ ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app/sharp-linux-x64.node
> │ │ │ │ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
> │ │ │ │ │ ├── readelf --wide --dynamic {}
> │ │ │ │ │ │ @@ -4,15 +4,15 @@
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libvips-cpp.so.42]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libstdc++.so.6]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
> │ │ │ │ │ │   0x000000000000000e (SONAME)             Library soname: [sharp-linux-x64.node]
> │ │ │ │ │ │ - 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app/sharp-lib:/nix/store/sq78g74zs4sj7n1j5709g9c2pmffx1y8-gcc-11.3.0-lib/lib]
> │ │ │ │ │ │ + 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app/sharp-lib:/nix/store/sq78g74zs4sj7n1j5709g9c2pmffx1y8-gcc-11.3.0-lib/lib]
> │ │ │ │ │ │   0x000000000000000c (INIT)               0x10000
> │ │ │ │ │ │   0x000000000000000d (FINI)               0x2e150
> │ │ │ │ │ │   0x0000000000000019 (INIT_ARRAY)         0x39898
> │ │ │ │ │ │   0x000000000000001b (INIT_ARRAYSZ)       32 (bytes)
> │ │ │ │ │ │   0x000000000000001a (FINI_ARRAY)         0x398b8
> │ │ │ │ │ │   0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
> │ │ │ │ │ │   0x000000006ffffef5 (GNU_HASH)           0x421c8
> │ │ │ │ │ ├── strings --all --bytes=8 {}
> │ │ │ │ │ │ @@ -1127,8 +1127,8 @@
> │ │ │ │ │ │  GLIBCXX_3.4.5
> │ │ │ │ │ │  CXXABI_1.3
> │ │ │ │ │ │  GLIBCXX_3.4.14
> │ │ │ │ │ │  CXXABI_1.3.5
> │ │ │ │ │ │  GLIBCXX_3.4
> │ │ │ │ │ │  XXXXXXXXXXXXXXXXX
> │ │ │ │ │ │  XXXXXXXXXXXXXXXXXXXXXXXXX
> │ │ │ │ │ │ -/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app/sharp-lib:/nix/store/sq78g74zs4sj7n1j5709g9c2pmffx1y8-gcc-11.3.0-lib/lib
> │ │ │ │ │ │ +/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app/sharp-lib:/nix/store/sq78g74zs4sj7n1j5709g9c2pmffx1y8-gcc-11.3.0-lib/lib
> │ │ │ │ │ ├── readelf --wide --decompress --hex-dump=.dynstr {}
> │ │ │ │ │ │ @@ -1551,17 +1551,17 @@
> │ │ │ │ │ │    0x000420c0 474c4942 4358585f 332e342e 35004358 GLIBCXX_3.4.5.CX
> │ │ │ │ │ │    0x000420d0 58414249 5f312e33 00474c49 42435858 XABI_1.3.GLIBCXX
> │ │ │ │ │ │    0x000420e0 5f332e34 2e313400 43585841 42495f31 _3.4.14.CXXABI_1
> │ │ │ │ │ │    0x000420f0 2e332e35 00474c49 42435858 5f332e34 .3.5.GLIBCXX_3.4
> │ │ │ │ │ │    0x00042100 00585858 58585858 58585858 58585858 .XXXXXXXXXXXXXXX
> │ │ │ │ │ │    0x00042110 58580058 58585858 58585858 58585858 XX.XXXXXXXXXXXXX
> │ │ │ │ │ │    0x00042120 58585858 58585858 58585858 002f6e69 XXXXXXXXXXXX./ni
> │ │ │ │ │ │ -  0x00042130 782f7374 6f72652f 30303264 67376832 x/store/002dg7h2
> │ │ │ │ │ │ -  0x00042140 6d623266 36387067 6d6b3368 6e687336 mb2f68pgmk3hnhs6
> │ │ │ │ │ │ -  0x00042150 67687938 62716861 2d71712d 332e302e ghy8bqha-qq-3.0.
> │ │ │ │ │ │ +  0x00042130 782f7374 6f72652f 6a323078 31327236 x/store/j20x12r6
> │ │ │ │ │ │ +  0x00042140 6e663976 626e3869 696d3277 38326773 nf9vbn8iim2w82gs
> │ │ │ │ │ │ +  0x00042150 32616e62 6b6a3271 2d71712d 332e302e 2anbkj2q-qq-3.0.
> │ │ │ │ │ │    0x00042160 302d3537 312f6f70 742f5151 2f726573 0-571/opt/QQ/res
> │ │ │ │ │ │    0x00042170 6f757263 65732f61 70702f73 68617270 ources/app/sharp
> │ │ │ │ │ │    0x00042180 2d6c6962 3a2f6e69 782f7374 6f72652f -lib:/nix/store/
> │ │ │ │ │ │    0x00042190 73713738 6737347a 7334736a 376e316a sq78g74zs4sj7n1j
> │ │ │ │ │ │    0x000421a0 35373039 67396332 706d6666 78317938 5709g9c2pmffx1y8
> │ │ │ │ │ │    0x000421b0 2d676363 2d31312e 332e302d 6c69622f -gcc-11.3.0-lib/
> │ │ │ │ │ │    0x000421c0 6c696200                            lib.
> │ │ │ │ │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app/wrapper.node
> │ │ │ │ ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app/wrapper.node
> │ │ │ │ │ ├── readelf --wide --dynamic {}
> │ │ │ │ │ │ @@ -1,11 +1,11 @@
> │ │ │ │ │ │  
> │ │ │ │ │ │  Dynamic section at offset 0x3caf1c8 contains 37 entries:
> │ │ │ │ │ │    Tag        Type                         Name/Value
> │ │ │ │ │ │ - 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app/sharp-lib:/nix/store/n9gpxija91il5a35fsrki4bmnsxz20kw-libX11-1.8.1/lib:/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app:/nix/store/lhx1vfbm2cdd57585rmi3i2v45wd9nrh-libXext-1.3.4/lib]
> │ │ │ │ │ │ + 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app/sharp-lib:/nix/store/n9gpxija91il5a35fsrki4bmnsxz20kw-libX11-1.8.1/lib:/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app:/nix/store/lhx1vfbm2cdd57585rmi3i2v45wd9nrh-libXext-1.3.4/lib]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libvips-cpp.so.42]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libX11.so.6]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libX11-xcb.so.1]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libbugly.so]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [librt.so.1]
> │ │ │ │ │ │   0x0000000000000001 (NEEDED)             Shared library: [libXext.so.6]
> │ │ │ │ │ ├── strings --all --bytes=8 {}
> │ │ │ │ │ │ @@ -134183,8 +134183,8 @@
> │ │ │ │ │ │  libvips-cpp.so.42
> │ │ │ │ │ │  libX11.so.6
> │ │ │ │ │ │  libX11-xcb.so.1
> │ │ │ │ │ │  libbugly.so
> │ │ │ │ │ │  librt.so.1
> │ │ │ │ │ │  libXext.so.6
> │ │ │ │ │ │  wrapper.node
> │ │ │ │ │ │ -/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app/sharp-lib:/nix/store/n9gpxija91il5a35fsrki4bmnsxz20kw-libX11-1.8.1/lib:/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/opt/QQ/resources/app:/nix/store/lhx1vfbm2cdd57585rmi3i2v45wd9nrh-libXext-1.3.4/lib
> │ │ │ │ │ │ +/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app/sharp-lib:/nix/store/n9gpxija91il5a35fsrki4bmnsxz20kw-libX11-1.8.1/lib:/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/opt/QQ/resources/app:/nix/store/lhx1vfbm2cdd57585rmi3i2v45wd9nrh-libXext-1.3.4/lib
> │ │ │ │ │ ├── readelf --wide --decompress --hex-dump=.dynstr {}
> │ │ │ │ │ │ @@ -4344,26 +4344,26 @@
> │ │ │ │ │ │    0x03cf0f50 58585858 58585858 58585858 006c6962 XXXXXXXXXXXX.lib
> │ │ │ │ │ │    0x03cf0f60 76697073 2d637070 2e736f2e 3432006c vips-cpp.so.42.l
> │ │ │ │ │ │    0x03cf0f70 69625831 312e736f 2e36006c 69625831 ibX11.so.6.libX1
> │ │ │ │ │ │    0x03cf0f80 312d7863 622e736f 2e31006c 69626275 1-xcb.so.1.libbu
> │ │ │ │ │ │    0x03cf0f90 676c792e 736f006c 69627274 2e736f2e gly.so.librt.so.
> │ │ │ │ │ │    0x03cf0fa0 31006c69 62586578 742e736f 2e360077 1.libXext.so.6.w
> │ │ │ │ │ │    0x03cf0fb0 72617070 65722e6e 6f646500 2f6e6978 rapper.node./nix
> │ │ │ │ │ │ -  0x03cf0fc0 2f73746f 72652f30 30326467 3768326d /store/002dg7h2m
> │ │ │ │ │ │ -  0x03cf0fd0 62326636 3870676d 6b33686e 68733667 b2f68pgmk3hnhs6g
> │ │ │ │ │ │ -  0x03cf0fe0 68793862 7168612d 71712d33 2e302e30 hy8bqha-qq-3.0.0
> │ │ │ │ │ │ +  0x03cf0fc0 2f73746f 72652f6a 32307831 3272366e /store/j20x12r6n
> │ │ │ │ │ │ +  0x03cf0fd0 66397662 6e386969 6d327738 32677332 f9vbn8iim2w82gs2
> │ │ │ │ │ │ +  0x03cf0fe0 616e626b 6a32712d 71712d33 2e302e30 anbkj2q-qq-3.0.0
> │ │ │ │ │ │    0x03cf0ff0 2d353731 2f6f7074 2f51512f 7265736f -571/opt/QQ/reso
> │ │ │ │ │ │    0x03cf1000 75726365 732f6170 702f7368 6172702d urces/app/sharp-
> │ │ │ │ │ │    0x03cf1010 6c69623a 2f6e6978 2f73746f 72652f6e lib:/nix/store/n
> │ │ │ │ │ │    0x03cf1020 39677078 696a6139 31696c35 61333566 9gpxija91il5a35f
> │ │ │ │ │ │    0x03cf1030 73726b69 34626d6e 73787a32 306b772d srki4bmnsxz20kw-
> │ │ │ │ │ │    0x03cf1040 6c696258 31312d31 2e382e31 2f6c6962 libX11-1.8.1/lib
> │ │ │ │ │ │ -  0x03cf1050 3a2f6e69 782f7374 6f72652f 30303264 :/nix/store/002d
> │ │ │ │ │ │ -  0x03cf1060 67376832 6d623266 36387067 6d6b3368 g7h2mb2f68pgmk3h
> │ │ │ │ │ │ -  0x03cf1070 6e687336 67687938 62716861 2d71712d nhs6ghy8bqha-qq-
> │ │ │ │ │ │ +  0x03cf1050 3a2f6e69 782f7374 6f72652f 6a323078 :/nix/store/j20x
> │ │ │ │ │ │ +  0x03cf1060 31327236 6e663976 626e3869 696d3277 12r6nf9vbn8iim2w
> │ │ │ │ │ │ +  0x03cf1070 38326773 32616e62 6b6a3271 2d71712d 82gs2anbkj2q-qq-
> │ │ │ │ │ │    0x03cf1080 332e302e 302d3537 312f6f70 742f5151 3.0.0-571/opt/QQ
> │ │ │ │ │ │    0x03cf1090 2f726573 6f757263 65732f61 70703a2f /resources/app:/
> │ │ │ │ │ │    0x03cf10a0 6e69782f 73746f72 652f6c68 78317666 nix/store/lhx1vf
> │ │ │ │ │ │    0x03cf10b0 626d3263 64643537 35383572 6d693369 bm2cdd57585rmi3i
> │ │ │ │ │ │    0x03cf10c0 32763435 7764396e 72682d6c 69625865 2v45wd9nrh-libXe
> │ │ │ │ │ │    0x03cf10d0 78742d31 2e332e34 2f6c6962 00       xt-1.3.4/lib.
> │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/share
> ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/share
> │ │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/share/applications
> │ ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/share/applications
> │ │ │   --- /nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/share/applications/qq.desktop
> │ │ ├── +++ /nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/share/applications/qq.desktop
> │ │ │ @@ -1,9 +1,9 @@
> │ │ │  [Desktop Entry]
> │ │ │  Name=QQ
> │ │ │ -Exec=/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/bin/qq %U
> │ │ │ +Exec=/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/bin/qq %U
> │ │ │  Terminal=false
> │ │ │  Type=Application
> │ │ │ -Icon=/nix/store/002dg7h2mb2f68pgmk3hnhs6ghy8bqha-qq-3.0.0-571/share/icons/hicolor/512x512/apps/qq.png
> │ │ │ +Icon=/nix/store/j20x12r6nf9vbn8iim2w82gs2anbkj2q-qq-3.0.0-571/share/icons/hicolor/512x512/apps/qq.png
> │ │ │  StartupWMClass=QQ
> │ │ │  Categories=Network;
> │ │ │  Comment=QQ
> ```

My understanding is that if I pass glib into buildInputs, autopatchelf will forcefully replace the glib used by qq with the glib I passed in
I also find it weird since gtk3 already references glib, but this does solve the problem
