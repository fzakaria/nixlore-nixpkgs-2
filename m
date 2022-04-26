From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: okteta, yakuake and pygtk leak dev packages in runtime
Date: Tue, 26 Apr 2022 20:23:03 +0000
Message-ID: <170486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170486
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I see a lot of dev packages on my system:
```
   nix-store -qR /run/current-system | grep '\-dev'
/nix/store/1s6ql728gwf3vcph00a6yzvz80cgkawm-harfbuzz-3.3.2-dev
/nix/store/66rvnvvwp6dmbb4i1nkpsgav09klshi7-zlib-1.2.12-dev
/nix/store/ysw3g2vspx2v5mj4jlsjkhgsk5zjsrdi-libxml2-2.9.13-dev
/nix/store/1vn4zwyynaiw1x8vgdj9vi2fhfkvvsbx-libxslt-1.1.35-dev
/nix/store/9vlb5aghn32wdg036c5nd8qbnh3xg2vs-libffi-3.4.2-dev
/nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev
/nix/store/ajl4sxhfgqzch5cnwq9rlsk19wxkq13n-glib-2.72.0-dev
/nix/store/1wanxv8w19caz474w35yjzvcscap055c-atk-2.36.0-dev
/nix/store/29ci2j5c12188a3akbfb0ggw2glmjka3-icu4c-70.1-dev
/nix/store/gja3fdcl7bnzg2cjdapgp6d6g0wiqscj-libpng-apng-1.6.37-dev
/nix/store/kqs3q7kbf1svxz4r3lvkipckl086hc6z-libjpeg-turbo-2.1.3-dev
/nix/store/v4b48a7014m94m3a6g5j916vj2k9d30q-xz-5.2.5-dev
/nix/store/nx1xnnrja5568cyp9r8kc9jfdflf5s2c-libtiff-4.3.0-dev
/nix/store/2d98gnn5sz17cb9zvkw58ci2bwn6qh8d-gdk-pixbuf-2.42.8-dev
/nix/store/yrp7hnh8rclhvlfxpm9ppxadbpbk76gm-libxcb-1.14-dev
/nix/store/38hkqa73k3gcpgxk8c736s4rqj6n3kkg-libX11-1.7.2-dev
/nix/store/4lr57pcibz4v7yzcywjjbrk5k7jiil1h-xcb-util-wm-0.4.1-dev
/nix/store/ark29cfi77v8j5hisgrmpd3ayhin994a-bzip2-1.0.6.0.2-dev
/nix/store/jxwjj3ak8n9wgmyfkr3j68jzqqffl6hf-freetype-2.12.0-dev
/nix/store/9lhfj42dxf9grrwqk2v375bb733bh3jf-fontconfig-2.13.94-dev
/nix/store/bsz8v048dx4v8a4ky27bw30qv5hm3rql-libXau-1.0.9-dev
/nix/store/ghf6lc2sd7p9kzwhyi8c9raahsrzann4-libXext-1.3.4-dev
/nix/store/imzql59xpa0k8sh6akab6n733znjzhq2-xcb-util-0.4.0-dev
/nix/store/kzj38ssh2qdbpd6dmzqgjbf5r5y2y6g7-libXrender-0.9.10-dev
/nix/store/77wicbhvcz8g94zjd28vrw3rq6ndb9lp-libglvnd-1.4.0-dev
/nix/store/l97ffy2wia7k3039cq1g24hi4kn5jvin-libGL-1.4.0-dev
/nix/store/q6ci7kwgccla2c8kpv7rqj23k8578b9a-expat-2.4.7-dev
/nix/store/bhgkpp2p3wg192c96hq669wizc1xpwva-cairo-1.16.0-dev
/nix/store/qwnd82izrxqh0s3mw064mx7xsx1kynv2-libXft-2.3.4-dev
/nix/store/5nyv2il4nfr3nplpiagdxwr75mwm2vjv-pango-1.50.6-dev
/nix/store/5s5ki2vsmgsrl72fy3n583p4g8ina92i-libXfixes-6.0.0-dev
/nix/store/7yi3rz6qf7gzp5zpp0b0cb6pg7p3adzp-libXi-1.8-dev
/nix/store/8l8cfgxafnl8hb1z6w2z64pg15w7qg0k-openssl-1.1.1n-dev
/nix/store/srg2bim63yrh90yfgs6g4rqj4wm1a7sc-gmp-with-cxx-6.2.1-dev
/nix/store/984d0p92vig60621advhb37pdr2kgv9b-cups-2.4.1-dev
/nix/store/9r4kh9n63jkck2nw36vwh6lnwlkmzy43-xcb-util-renderutil-0.3.9-dev
/nix/store/ai35s2cvy25qbnb3xd6p959psynpsvpz-xcb-util-keysyms-0.4.0-dev
/nix/store/d2nm8bfnnz8nafbm9rdkvlp8ifxr815d-libdrm-2.4.110-dev
/nix/store/802s62hd9hqvrq8v0nmjv9m3vy1iym8f-libXrandr-1.5.2-dev
/nix/store/f2f3mmxq1690wjzzrmfx0kg1g4phaqqp-libICE-1.0.10-dev
/nix/store/hmajb49fq2f0fvp853y33ypsvkq35j66-wayland-1.20.0-dev
/nix/store/i2c33539zgwy48343n829zmkyqq7lbfp-libXcursor-1.2.0-dev
/nix/store/kqwwcb8hhyfwz86mifqhixi6vrg7bhv1-libXinerama-1.1.4-dev
/nix/store/mka5pfgkkx4mp0hj7jhxwm9rmkcrx43n-libXcomposite-0.4.5-dev
/nix/store/s4hrnmc41nn9n0bycvd7ssfpbm62zbcf-libSM-1.2.3-dev
/nix/store/dsvwivybx5xnw4rhf3k3kgr5g35ylgn1-gtk+3-3.24.33-dev
/nix/store/igz51dvincwvf96ilsvpjhswkzigsivf-dbus-1.12.20-dev
/nix/store/i0612v7kc416h0pvzq0kq0z5cks2vpp0-at-spi2-core-2.44.0-dev
/nix/store/lh9rayfvdhvvz08ifv1kqchk3m7vs63s-pcre2-10.39-dev
/nix/store/mjkhmhd1x22zk2w5hycyv9jrwyjnr93b-libxkbcommon-1.4.0-dev
/nix/store/nrbm90mfg67iwj98h50ikc33bj9m1kbp-xcb-util-image-0.4.0-dev
/nix/store/x6sgybml42ng9k9hfjyk9j14qplk9f80-sqlite-3.38.2-dev
/nix/store/yfwkpmddsfzl8nkam6q4xr5njhd253h7-systemd-250.4-dev
/nix/store/byyibx4ql3r5w7x5pdbgfbvkc5hzwcdc-qtbase-5.15.3-dev
/nix/store/2kjcikca67n24rwrlydd5zfjc5zam867-kdbusaddons-5.93.0-dev
/nix/store/6x5x45q14g9jwgwf8ffx7yd32v5dbvw7-ki18n-5.93.0-dev
/nix/store/jwanrq2ipb5gfs1y1spi5rgaz586z6i7-karchive-5.93.0-dev
/nix/store/3jcmicn09nnq875q7szdzg11c7vzxjch-kdoctools-5.93.0-dev
/nix/store/5r2d5grlhhzyifd199g372ill76b9i9f-kcoreaddons-5.93.0-dev
/nix/store/63mcnbhiaaajkdpwp7d0vq9v2hskna43-kitemviews-5.93.0-dev
/nix/store/7gfj68bmwiqqp1x7g29bw50nsvm45n1f-sonnet-5.93.0-dev
/nix/store/dagm6fz21nrw2b5hfvkk5ww3v50yj154-kconfig-5.93.0-dev
/nix/store/mk0gq51m1vzcmv91y67sgpkz337vky0q-kwindowsystem-5.93.0-dev
/nix/store/g6vkfi5g1daf043daixz0raq1lr9j6cr-kcrash-5.93.0-dev
/nix/store/81wjc5s5zcjm6mhnbrnnyvx95hlfvs7k-kservice-5.93.0-dev
/nix/store/ah98qp2z4larf0s85c7mvqcgqjassgqq-kguiaddons-5.93.0-dev
/nix/store/nwxqp90yqrxg1bks0q1wh6x89v8x8qrg-qtsvg-5.15.3-dev
/nix/store/yg71h4572iyhzxr8scik9qxghhlkcb2x-qtdeclarative-5.15.3-dev
/nix/store/jkgl47z7gxyibsw6yzr4ws12hgsvx0df-qttools-5.15.3-dev
/nix/store/wkkch35m7gpjiy4lgy0x0cnvf7sz1lwz-kauth-5.93.0-dev
/nix/store/zkky9j5l9xhmrx5lzkfsg6sjkgzm36fa-kwidgetsaddons-5.93.0-dev
/nix/store/zvrzcsnqxj1nh5z2lpxh0rzbqqjsi3zi-kcodecs-5.93.0-dev
/nix/store/mdlw33nfn8s7p9lgm89mpkkb14fgn22n-kconfigwidgets-5.93.0-dev
/nix/store/8ydgcrnchxz0jygsxb5xb8ddyh9b0c8f-kiconthemes-5.93.0-dev
/nix/store/l3g5cvj1lqjjfh3i4y944s3kvzr2l1ai-kcompletion-5.93.0-dev
/nix/store/05cxk8vn9l2p4cii13rra52vgsvr2y2c-ktextwidgets-5.93.0-dev
/nix/store/n278lhr1yagddwdkbal6w5wl7k4si933-systemd-minimal-250.4-dev
/nix/store/5my22f291i6zyrnz345msdic3ccpgmji-libusb-1.0.25-dev
/nix/store/k8fgn28n88z67c78ads052l8mgf5lkd1-qtquickcontrols-5.15.3-dev
/nix/store/3z8afdb9y6hpyig17hfry0pmagghz1kf-gtk+-2.24.33-dev
/nix/store/kfkl0xg02x0rb130a690sm3ynkrjvs8v-python3.9-pygobject-3.42.0-dev
/nix/store/2zhksr9v2yhly31bvlfamf28hdn3bbzk-libaccounts-glib-1.24-dev
/nix/store/4cj86i9lvn2wic5376wril53jpydnfnc-kjobwidgets-5.93.0-dev
/nix/store/gv7q8kkxald4qbnqrlmmq32nyw21rl0k-attica-5.93.0-dev
/nix/store/j723ilhainch506nlnvjrvv2vj7i1wdb-kglobalaccel-5.93.0-dev
/nix/store/lghmkkzanz8r0560dfyzis3ca0x38q3g-kxmlgui-5.93.0-dev
/nix/store/airl7yli0v4cqi4izmyamax13f8lz2ld-kbookmarks-5.93.0-dev
/nix/store/ch6p3rd7r5ijm7s29npbgnlk30lwrgvy-kded-5.93.0-dev
/nix/store/fd8w8f44g9a2qjx6smcj0apmdfylp679-solid-5.93.0-dev
/nix/store/z74g6bswkan4d1y0iwbai13hab20v9bq-knotifications-5.93.0-dev
/nix/store/z9s0559cp7319kxcqargyxbfhjk6maai-kwallet-5.93.0-dev
/nix/store/c66am37518f24jvv3n57gbwimzz96an1-kio-5.93.0-dev
/nix/store/4bkpp2jpkvj90qk2kxas601lmyr2fh73-kinit-5.93.0-dev
/nix/store/12d28nw0w2d9gw8cm94yfs5529mkhi06-syndication-5.93.0-dev
/nix/store/16fv8dazigxfzj8c7x445z8k0f8xvxn4-kpackage-5.93.0-dev
/nix/store/a46bmiw58v3b7mkyfbfl4bs7gqzw1pag-kirigami2-5.93.0-dev
/nix/store/hix9hpwp1zqm0zxg73vhf68jfvyqzlvd-knewstuff-5.93.0-dev
/nix/store/51apyva0jgvfj349jxidzld3mzd10dgc-kdeclarative-5.93.0-dev
/nix/store/v61mssd82m0ykp6knbm5jl14d8s4bdah-kcmutils-5.93.0-dev
/nix/store/z88f3x21a6cc8zlxkhrvs938nrpwsm9z-kparts-5.93.0-dev
/nix/store/jq2ybvjjzymn8cfhwdhqnxb52c0mw1ig-pipewire-0.3.49-dev
/nix/store/k5f3aq38czp3wbqnp2c40q2lgqlpzd3i-knotifyconfig-5.93.0-dev
```
It seems, most of them are pulled by okteta and yakuake while dev package of gtk2 is pulled by pygtk2 (that is pulled by gimp on my system)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install those packages via environment.systemPackages

### Expected behavior
I don't think those packages are required for these applications and pygtk to work, so I expect they don't pull them :)

### Notify maintainers
@peterhoeg @bkchr @fridh
(is pygtk unmaintained?)

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.2-zen3, NixOS, 22.05 (Quokka), 22.05.20220423.bc41b01`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - nixpkgs: `/etc/static/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170486
