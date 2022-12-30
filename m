From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase depends on gdb via valgrind
Date: Fri, 30 Dec 2022 10:01:01 +0000
Message-ID: <208246.c1367830298@nixpkgs.nixlore.dev>
In-Reply-To: <208246@nixpkgs.nixlore.dev>
References: <208246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208246#issuecomment-1367830298
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

valgrind was not in my qt6 draft in #141883

https://github.com/milahu/nixpkgs/blob/797f63f9547c5fb7ab4de1a53eb564430a440da4/pkgs/development/libraries/qt-6/modules/qtbase.nix#L198
```nix
    libthai # for pango
    libdrm
    libdatrie # for libthai
    #valgrind # for libdrm. TODO add? or is it bloat?
    #tslib # touchscreen
```
valgrind was added in #169296
 https://github.com/NixOS/nixpkgs/blob/a81fb7121a623a7ead76e0635865cd49174ade49/pkgs/development/libraries/qt-6/modules/qtbase.nix#L132
but valgrind or gdb dont show up in the closure of qt6.qtbase

qt6.qtbase
```
cd nixpkgs

nix-build . -A qt6.qtbase
/nix/store/w3aai41xqqwnph8z1gjxz1rh1l0lvzj4-qtbase-6.4.1

nix path-info -Shr ./result | sort -h -k2 | grep -i -e valgrind -e gdb | wc -l 
0

nix-store --query --tree ./result | grep -i -e valgrind -e gdb | wc -l
0

nix path-info -Shr ./result | sort -h -k2 | tail -n10 
/nix/store/14iczcypjd8zbpmpdskv71nkkkfj7akp-libwacom-2.4.0                               184.4M
/nix/store/31xq98dxcky9xa0pr30w48baf6sn51nv-libinput-1.21.0                              185.2M
/nix/store/03d47l05sxs0bd5s90f5z5d3007jyhpw-libqmi-1.30.8                                190.0M
/nix/store/lw06l1fh6h6vypa1qh48b944gkz8qhsq-modemmanager-1.18.12                         203.2M
/nix/store/rv6nydaizz3n8s3l3jv6pss0pzxn3yzm-gtk+3-3.24.35                                272.7M
/nix/store/5jy252nz99cizav25jc1hblgd76qvl8k-stoken-0.92                                  272.9M
/nix/store/xcpa4hi2s7nmmfabbfcc8fqpv8kdxq5a-openconnect-9.01                             347.0M
/nix/store/ibk3nqilak70yr0y75zq6iwkq67ny7zq-networkmanager-1.40.6                        392.6M
/nix/store/s7zix2y6mvpk2ndj7qzij56h7ng39ak1-libproxy-0.4.18                              393.0M
/nix/store/w3aai41xqqwnph8z1gjxz1rh1l0lvzj4-qtbase-6.4.1                                 444.8M
```
to compare, qt5.qtbase
```
nix-build . -A qt5.qtbase 
/nix/store/n4irhv1whp1amqq1ca713l62hqm58j0i-qtbase-5.15.7-bin

nix path-info -Shr ./result-bin | sort -h -k2 | tail -n10 
/nix/store/0h9w3gn2xp3v37r725v7djxlpz18d9f9-at-spi2-core-2.46.0                          121.4M
/nix/store/j2f9zsfla3agqq2qd00i80l9l901c0p4-tracker-3.4.2                                123.7M
/nix/store/ywszsbpp7d36wpgmnksr3xzl640xz4n1-cups-2.4.2-lib                               130.2M
/nix/store/9rjdvhq7hnzwwhib8na2gmllsrh671xg-systemd-252.1                                169.3M
/nix/store/3274lc9zaq04drywybqb7zhckl2w4smk-libgudev-237                                 183.6M
/nix/store/14iczcypjd8zbpmpdskv71nkkkfj7akp-libwacom-2.4.0                               184.4M
/nix/store/31xq98dxcky9xa0pr30w48baf6sn51nv-libinput-1.21.0                              185.2M
/nix/store/rv6nydaizz3n8s3l3jv6pss0pzxn3yzm-gtk+3-3.24.35                                272.7M
/nix/store/9lcgwnc70f4wj1czklczql7akwcv24mi-qtbase-5.15.7                                290.4M
/nix/store/n4irhv1whp1amqq1ca713l62hqm58j0i-qtbase-5.15.7-bin                            383.7M
```
so ... no problem?

edit:

qt6.qtbase.dev
```
nix-build . -A qt6.qtbase.dev 
/nix/store/y1m61ayisqmp29ckzi0qq4fp640qfl3l-qtbase-6.4.1-dev

nix path-info -Shr ./result-dev | sort -h -k2 --reverse | head -n 50
/nix/store/y1m61ayisqmp29ckzi0qq4fp640qfl3l-qtbase-6.4.1-dev                               1.6G
/nix/store/0wvf5i2lj5nhadwk7xr6pf121sihkqyx-valgrind-3.20.0-dev                          931.1M
/nix/store/6aclbdirjcsdi50vs6p3072vlpxc1k8f-gdb-12.1                                     834.4M
/nix/store/w3aai41xqqwnph8z1gjxz1rh1l0lvzj4-qtbase-6.4.1                                 444.8M
/nix/store/s7zix2y6mvpk2ndj7qzij56h7ng39ak1-libproxy-0.4.18                              393.0M
/nix/store/d1li647i37plyg01ks20j8lx6gcp3f2w-libproxy-0.4.18-dev                          393.0M
/nix/store/ibk3nqilak70yr0y75zq6iwkq67ny7zq-networkmanager-1.40.6                        392.6M
/nix/store/xcpa4hi2s7nmmfabbfcc8fqpv8kdxq5a-openconnect-9.01                             347.0M
/nix/store/wn31i3dzwahz6ccws8bs1nwyqrpgsvj7-gcc-wrapper-11.3.0                           277.1M
/nix/store/5jy252nz99cizav25jc1hblgd76qvl8k-stoken-0.92                                  272.9M
/nix/store/rv6nydaizz3n8s3l3jv6pss0pzxn3yzm-gtk+3-3.24.35                                272.7M
/nix/store/sxdx80lmk4zkhb51f4x5dgqvxgmx55wl-gcc-11.3.0                                   241.4M
/nix/store/lw06l1fh6h6vypa1qh48b944gkz8qhsq-modemmanager-1.18.12                         203.2M
/nix/store/03d47l05sxs0bd5s90f5z5d3007jyhpw-libqmi-1.30.8                                190.0M
/nix/store/jfspci4py9rwh9djvk7qlgqlzshm38s4-util-linux-2.38.1-dev                        185.9M
/nix/store/6wnx8cj5v6lzc8ih9v0dkr0cakwbf6dl-util-linux-2.38.1-bin                        185.7M
/nix/store/31xq98dxcky9xa0pr30w48baf6sn51nv-libinput-1.21.0                              185.2M
/nix/store/14iczcypjd8zbpmpdskv71nkkkfj7akp-libwacom-2.4.0                               184.4M
/nix/store/3274lc9zaq04drywybqb7zhckl2w4smk-libgudev-237                                 183.6M
/nix/store/02ggkplpkvdjkr20bylnidhn7cyh66m4-glib-2.74.3-dev                              180.6M
/nix/store/kwdadpz8811i1p4m04027qk938wpyfpc-vpnc-scripts-unstable-2021-09-24             180.3M
/nix/store/527d546ly84335xchhr8qnb843q1vdvc-dhcpcd-9.4.1                                 169.8M
/nix/store/zcyz05g4f6h0h5iadkjvvgbdyz9in22s-systemd-252.1-dev                            169.5M
/nix/store/9rjdvhq7hnzwwhib8na2gmllsrh671xg-systemd-252.1                                169.3M
/nix/store/25m9gvi0yp9bvqghx33jjzgpdfkpwb69-lttng-ust-2.13.1-dev                         134.2M
/nix/store/rnymfl0h7w4wd9wvdq4y64xj43pk5cbg-valgrind-3.20.0                              133.3M
/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9                               131.4M
/nix/store/4cr3ncxgld1rh8g78i2n62xph34cw6c8-lttng-ust-2.13.1-bin                         131.4M
/nix/store/ywszsbpp7d36wpgmnksr3xzl640xz4n1-cups-2.4.2-lib                               130.2M
/nix/store/j2f9zsfla3agqq2qd00i80l9l901c0p4-tracker-3.4.2                                123.7M
/nix/store/0h9w3gn2xp3v37r725v7djxlpz18d9f9-at-spi2-core-2.46.0                          121.4M
/nix/store/6p9vp3h30bl1zcdpayx93vfsg5cn2f7i-avahi-0.8                                    116.6M
/nix/store/4chhzvpixarcfdmmqa77bkjrkv4fln0p-polkit-122                                   111.3M
/nix/store/c40njvxjchqxlkgakvhmrzxigqj11vwi-cmake-3.24.3                                 107.6M
/nix/store/5l8ssr9hcqakgdgy50mhckrwldsfxb39-openssl-3.0.7-dev                            103.7M
/nix/store/rwh0b2ipyp6fs3a22vjzw4p1zab1kx8l-cryptsetup-2.5.0                             101.9M
/nix/store/10vrgdkvgnp04wmfw0ky48g08x8qc3ry-openssl-3.0.7-bin                            101.8M
/nix/store/rybnwbk326kircfrjlldx1y7y9ydk1gi-libfido2-1.12.0                              100.6M
/nix/store/b1949pfp1kbbxw9v392pqdd20k283068-dnsmasq-2.87                                 100.3M
/nix/store/8m5qc69lgdfpq52dph0laggwlphznwq6-dbus-1.14.4-dev                               99.1M
/nix/store/xbzkffl6akgbc1cmjxy708rj4wbs5f2l-dbus-1.14.4                                   98.9M
/nix/store/lyvgw6wxb61l2c1krpr2hzprd34cms4v-dbus-1.14.4-lib                               97.7M
/nix/store/n48i43wkly6kfhxz4ypcxbsv2pr7ggzh-perl-5.36.0                                   94.6M
/nix/store/vhfi88ilb8gb4357cj392k78l5nq2na1-lvm2-2.03.17-lib                              93.6M
/nix/store/iap1if4pm6h6sacydm344p38j182c189-systemd-minimal-252.1                         93.2M
/nix/store/n26f1y06w8jp4frm21vk4q1dfxlh6496-source-highlight-3.1.9                        92.6M
/nix/store/sn6b0gng482wqyfw1nf096k989h2yy0g-boost-1.79.0                                  90.4M
/nix/store/lmr9gzvvxrdq0akic1fls9jklh4kq2vf-icu4c-72.1-dev                                84.4M
/nix/store/62fb427ncxaaksa2k59rhbilfg68v20x-binutils-wrapper-2.39                         84.0M
/nix/store/wkmc51s1nyyic7ym9c44k57wk8aqlpp9-icu4c-72.1                                    76.7M
```
