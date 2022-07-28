From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Thu, 28 Jul 2022 01:57:45 +0000
Message-ID: <170215.c1197562773@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1197562773
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaned up and squashed, ready for review.

I've built my entire workstation environment minus [`firefox`](https://www.talospace.com/2022/04/firefox-99-on-power.html), [`chromium`](https://groups.google.com/a/chromium.org/g/chromium-dev/c/z5qbhoV-fNU/m/jPt1PY_MAgAJ), and [`ring`](https://github.com/briansmith/ring/pull/1057) with this PR:
```
$ nix-store -q --references /nix/store/63js5w3bsr0dr5s20yvyn2fpw7y42420-myPackages-all.drv | sort -k 1.45

/nix/store/1g6wrzqzp3w6gx9cmvx2xnj6czff4ax1-abiword-3.0.5.drv
/nix/store/n6ij22jas9i8mx4vy6bpjqjaln8bdn8p-acl-2.3.1.drv
/nix/store/llkjmyr74lrpwg4zgr9smg4z1mdsi0yh-adwaita-icon-theme-42.0.drv
/nix/store/4pq2c3i626y3n51rgb6mpk7j7krbfi1g-alacritty-0.8.0+sixel+sixel24+noclipboardtabs.drv
/nix/store/5przmxdbaszv3vjxj7dq0cq16x9j2mx4-alsa-utils-1.2.7.drv
/nix/store/gmvnzcg7rmsgzw869i4pgx07491xzln2-attr-2.5.1.drv
/nix/store/64mxmqjzpvrqpq64bhary68sl0n2fqxj-autoconf-2.71.drv
/nix/store/8050zbjglvdi15rkq8xh9rx2na01ph7q-automake-1.16.5.drv
/nix/store/flrag4rg2gb00n0661h481z77zwx8a3v-bandwhich-0.20.0.drv
/nix/store/w65dmrlxq9ayiad2g2wrz51dhg1zl3vx-baresip-1.1.0.drv
/nix/store/v4iy1q05b87rc5rn890yv8955c4c3prw-bash-5.1-p16.drv
/nix/store/gih28pyhrdkzap4fahw7mmwjrq7lalh8-bash-interactive-5.1-p16.drv
/nix/store/3ns6bnphlnd6zgybhfkidizz9kr5c0rx-bat-0.21.0.drv
/nix/store/b4ijr12mazwngipfyj9v2997jl0cq7gr-bind-9.18.4.drv
/nix/store/vanpkyxbgz6kb4fjlpzpi87mh0r5gsiv-bison-3.8.2.drv
/nix/store/dy0493l2w6b5f8936d0s85j5r5wd7rdw-broot-1.14.2.drv
/nix/store/qdb707ng6lnxbwzrmhkc992x0cyx7sr8-btrfs-progs-5.18.1.drv
/nix/store/jmvdi7cnbxdkhkv7ks4mdxfrxxfrx8s6-builder.pl.drv
/nix/store/liiixsp49zhp3xamzi0z1anblng4k5ir-busybox-static-powerpc64le-unknown-linux-musl-1.35.0.drv
/nix/store/sgib3zi9sc9x92k6zd35pyz09zgy71i8-bzip2-1.0.8.drv
/nix/store/bzmsdidfgn572ifn1mjij29dx084pb51-calibre-5.42.0.drv
/nix/store/mqyl0718dbxhlf2fh826rl808sq283na-cargo-1.62.1.drv
/nix/store/kv36rzyg00ar7y9j7j669f6q0v1yphm9-cargo-flamegraph-0.5.1.drv
/nix/store/ck08d4xrfp5byilrikjq7gqwminpj074-cbfstool-4.14.drv
/nix/store/a83v7lhl9f5lawl5x1c5ac8nfp1jzd03-claws-mail-4.1.0.drv
/nix/store/ikaqqhx4120bzh4i164pjbmp5s129pac-cmake-3.23.2.drv
/nix/store/46ycydm68id7nqy8vcvv6ccnaqklrii6-colordiff-1.0.20.drv
/nix/store/gvfx2vklnd5057ibp52czip1lnwp8ks6-coreutils-9.1.drv
/nix/store/3hjlnqipxsfiby101nmzdhwsbhnvbyf7-cpio-2.13.drv
/nix/store/ak2yx7505jkrxjxsvjwk3i2vscjp94y9-crate2nix-0.10.0.drv
/nix/store/5a0ix8cjvdy2blq2r7x32r80s3v11psk-cryptsetup-2.4.3.drv
/nix/store/hs5dd3s35wg76j07hgx2yf4bscqb9gxd-curl-7.84.0.drv
/nix/store/hb8y5h60frgxaa1qrzpdh6vw3mdplp8k-ddcutil-1.2.2.drv
/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
/nix/store/dqs5vwpnxsapbzg9zy9cw9g37yhsnzn6-diffutils-3.8.drv
/nix/store/mxjbwfhjgc2yiw10wk05963dbgdm730n-djbdns-1.05.drv
/nix/store/jdpj1ylmzyc01x0j40q73wdnn139gk97-dosfstools-4.2.drv
/nix/store/abzwhm9zlljgz7siiv8h2jqmy0xsnngg-dtc-1.6.1.drv
/nix/store/fzd14qpxxzlfcxqpl5m8pis81vk5cvrv-e2fsprogs-1.46.5.drv
/nix/store/wr9wqw353c6s8ln248m44brs3a4g7xz0-edac-utils-unstable-2015-01-07.drv
/nix/store/98pfcbsmidfisf0mrn4bdwdb28s62q2n-egl-wayland-1.1.10.drv
/nix/store/gj115f80nhf0jp73cb8cnah67nd1pzw0-eject-util-linux-2.38.drv
/nix/store/hgcsaj7k3p6jyd7j0rfly5xd4fqjv82h-emacs-nox-with-packages-28.1.drv
/nix/store/ichd8h96bcwkgsfs84izf7yy4v7gsbgl-eudev-3.2.11.drv
/nix/store/fw13zab27w31gdgviiwn7ilxqng8p5cj-evince-42.3.drv
/nix/store/sp9hj13ni37d03wc1diy5d5x46xw2a38-evtest-1.35.drv
/nix/store/g5qnyvgnpj515qac5rqzm49ydlfw5lfb-execline-2.9.0.1.drv
/nix/store/9yghizb24gxm1xwd1khl1kn5lnmf88la-feh-3.9.drv
/nix/store/pkb8005b2pk068ri3p4w8v0s5dsjy7xd-ffmpeg-4.4.2.drv
/nix/store/knmp2sq1rydc5k50lc9i4ijc4jy2xi2m-file-5.42.drv
/nix/store/vqms6ldx4l4yrkl33p48xwrdk88pa1gy-findutils-4.9.0.drv
/nix/store/rfs2jcbcnz0p0ss0d0vjdypq56k6xivw-flex-2.6.4.drv
/nix/store/9nvmpdahdghmmwvhz3lli7kc1v9yr62g-freerdp-2.7.0.drv
/nix/store/06q7a7lpghj3jzp10iq680h753fslg09-gcc-wrapper-10.4.0.drv
/nix/store/n65nwvywsxzq4yhzicjd79kkwdw2ydm9-geckodriver-0.30.0.drv
/nix/store/41mfrx293iv4am6kcwbcmh7lkvqslqgm-ghostscript-with-X-9.56.1.drv
/nix/store/7990ycixyagrsqgw7f467bk2kldrlmhh-git-2.37.1.drv
/nix/store/i5156585lbzwi6vaq43b5q31qr7z107x-git-bug-0.7.2.drv
/nix/store/yfbsz2ig0ng7w628igr3554ka40fqbqs-gnugrep-3.7.drv
/nix/store/cq95d88bjxdb1p0alxi5c46rj9dv5z4x-gnumake-4.3.drv
/nix/store/hdr49vjyq3dwd9jcwplv7ph2yl8nkwmx-gnupg-2.3.6.drv
/nix/store/ji9hv3qfn4mpcg83l0lfyc6sajxfwv3q-gnutar-1.34.drv
/nix/store/csp50isdmxfjwk6ravsjbihxkx3npdwa-grim-1.4.0.drv
/nix/store/9vhsfdr8bq38bf7ikn450q3vp5ffx9kf-handlr-unstable-2021-08-29.drv
/nix/store/l32xjli23ib30ra9wk1bq3m3jah1y1ag-haveged-1.9.18.drv
/nix/store/yymr385njccvq77bm2pnsdnfpkh7jv4x-hostname-net-tools-2.10.drv
/nix/store/6gs0ln0nkgacs7hl0yp6hd6vb4xpfqif-htop-3.2.1.drv
/nix/store/z9z0l9hncy48nmmvr12imlnhwlqnk4n4-iftop-1.0pre4.drv
/nix/store/q0li9m2s397m3bihphi128vby92z48j2-imagemagick-7.1.0-43.drv
/nix/store/flqmq81nd89wmpdlrmjysx628xshgq4i-inetutils-2.2.drv
/nix/store/cymysn4myms32dz6wl86yv5kfa96m244-inkscape-1.2.1.drv
/nix/store/m7fv70s4zh5vxpabcannm9gsr223372i-iotop-0.6.drv
/nix/store/dy0x2h48czgy2pgwmmchkm2gp54d6wkh-ip2unix-2.1.4.drv
/nix/store/nm10sc10fz9khxmvpw6rrnmi0hgb66xp-iproute2-5.18.0.drv
/nix/store/ws15dz24bic01izyqzs1v8smiq9g678n-iptables-1.8.8.drv
/nix/store/4207s9xnys5916ssgvfbmqp8qs94ma2r-iw-5.16.drv
/nix/store/aik6558j1fkkiqd6k297vzzcl5rxfh1n-jless-0.8.0.drv
/nix/store/9zl9wzwy1g399r7x9kgr6mn1j2kp38dq-jq-1.6.drv
/nix/store/0b2l7d6k9qsphkbmlacdqnigb495hb0y-kexec-tools-2.0.23.drv
/nix/store/xa8f0myj2p6nrf34dsf5cgq87vn5bfx1-killall-psmisc-23.4.drv
/nix/store/bnk00zy0mbkbb9h0ykh6mz9wihv3dz2k-klayout-0.27.8.drv
/nix/store/6ygad3knd2rrm0yhwrw2mnn3n8n0ahsv-lame-3.100.drv
/nix/store/pznrhfzsn432ycnj8v9d2fy3qjrysgpi-less-600.drv
/nix/store/fmk0fm2m8k48v87wsj00y7pk485n81v2-libressl-3.5.3.drv
/nix/store/s5078f47mkkb9r38hbr38rsbw2clzfi0-lm-sensors-3.6.0.drv
/nix/store/p5p7ypc7yv2nmyaxrcyfpsxn7w1c09y0-lsof-4.95.0.drv
/nix/store/361gk6zvqqqvghx6myimss2pf5kjjhch-lz4-1.9.3.drv
/nix/store/xbl9hb5yzny959q8mgif3n886x5ccjn0-man-db-2.10.2.drv
/nix/store/vwznwhkj2hp1n2dg1v0p953gvvm9qgsy-mesa-22.1.4.drv
/nix/store/3im4nz489g83wnnv4v0iib9pnak953jg-meson-0.61.2.drv
/nix/store/3dxyv0ijr8hidb0np60s1kmk9y41qn9p-minicom-2.8.drv
/nix/store/v2j2jdkwniny0jh2q0wyc7zg45k8lvyk-mmc-utils-unstable-2022-07-13.drv
/nix/store/gws92bkf1vpzs68fb5x2w0clfk30vz9j-monolith-2.6.1.drv
/nix/store/7zwlrlqgnalc8xhijnbsyhxb7bqlwa8k-mousepad-0.5.10.drv
/nix/store/yaf7ivhngd4klk0qh0hxinpsf60vfhi7-mozlz4a-2018-08-23.drv
/nix/store/xwklfp4cwjnmaqcdxwm4l34g3cz0izsh-mpv-with-scripts-0.34.1.drv
/nix/store/bg893kp7z5vi085561sr3d58ix5h5f9c-nfs-utils-2.5.1.drv
/nix/store/1vix6p8z92xdbyj49i4fs8g708hm50b6-nftables-1.0.4.drv
/nix/store/z5nxbzwhwhdv7f4ip4l62vsazy1j3zlw-ninja-1.10.2.drv
/nix/store/5i3icqj0why72z367hp13373jnjmcyy1-nix-diff-1.0.18.drv
/nix/store/ggcr2sxx9809hjgvd31f9ay2z87z7wxs-nix-tree-0.2.0.drv
/nix/store/zbgxsbm5rj1l0icghlski1vhb63jsra4-nmap-7.92.drv
/nix/store/c8v5brkfrywyaml88c0gdrpqmmqfy4hk-nox-0.0.6.drv
/nix/store/715zzq7lp3g80pg28jwpjl2j643q1bz7-numactl-2.0.14.drv
/nix/store/skp35wxzvlk8hxiixwikv0m8x5zys59z-numad-0.5.drv
/nix/store/m70z89irh197fl0gi316ndi1yrsy0zjj-okular-22.04.3.drv
/nix/store/ypdzd8i2s68jkq2hgmxqmvray100l4lr-openscad-2021.01.drv
/nix/store/8gj2j5qgj6117759x0081ss886msg1bi-p7zip-17.04.drv
/nix/store/6834bzvrkz4s8bk2jyf5d6il10biagwa-parted-3.4.drv
/nix/store/q454as94jn5v15pz2r5kkramfihzagxx-patchelf-0.14.5.drv
/nix/store/wzad1kqk7hh7q0vph4lpmwjwv3xd009m-pcmanfm-1.3.2.drv
/nix/store/p2npz9p0zd91g4rx19s1yzzwxw0ivg73-pdfgrep-2.1.2.drv
/nix/store/sgp2r22dprb3xqff1vhfrz9qddld0a8h-perl-5.34.1.drv
/nix/store/rs260lngxsq02amk0w5b01rhvmvk860q-pv-1.6.20.drv
/nix/store/h15a1hzkq45slsncf93aqy6wq3dq1mr0-python3.10-yt-dlp-2022.07.18.drv
/nix/store/71pbv29yqdpwhrb892d8fwr3rpd7xn77-python3.7-ffpass-0.5.0.drv
/nix/store/p080k6jl4ypl83qyl1apjn4qdhfn9mjz-ranger-1.9.3.drv
/nix/store/i6cvb2bvnach9i95ddmcx8syfmxqn0zs-recoll-1.32.0.drv
/nix/store/im3k204ilyixdznxn4yas0zjnp07h0ps-ripgrep-13.0.0.drv
/nix/store/qawxzhhgh04m8d6zi3xp29pc6afd548i-rox-filer-2.11.drv
/nix/store/bwzpycjg4ynkk485j6yzc591km4pqalh-rsync-3.2.4.drv
/nix/store/xr8qmh1il5r8gbaf5lai16jjak10jrjj-runit-2.1.2.drv
/nix/store/clwmikz7wzhy7bhn8sb1265v4y21xyp6-rust_cargo-download-0.1.2.drv
/nix/store/f3wcnb39d970n1nl7i7xywnf8jwcqd4x-rustc-1.62.1.drv
/nix/store/bp44whai90rahjdzsq7c41g68pknr9gq-rusty-man-0.5.0.drv
/nix/store/vb9i1ly7bsgiglsz187c8g9af318l4wj-s6-2.11.1.2.drv
/nix/store/5mcsd94i6n7pkvcg4b6xg3imc0vf7j90-sc-im-0.8.2.drv
/nix/store/g57f03rfm3nqzi6di0hjlqlmq1glxy1z-screen-4.9.0.drv
/nix/store/07kkc4fhabnil89gj3p07j7n0kcgl1vx-seatd-0.7.0.drv
/nix/store/rgn043pgynqys513qffqqiln5jrqh193-signify-31.drv
/nix/store/7d8wlv02g1677s566kimipg84gdinmqy-slurp-1.3.2.drv
/nix/store/pzfris6pw40xk8wrvrzaprkwnv9pr7rr-smartmontools-7.3.drv
/nix/store/bdv2z1c80vdsrfvbwydmlxsgfljrgzb9-socat-1.7.4.3.drv
/nix/store/fndqa1wvgmcyr33fcjq1jldgcsrlxlkc-sqlite-3.39.2.drv
/nix/store/6lrc055ikgblyg7f7nx9cair4b9a1mdl-stdenv-linux.drv
/nix/store/v8lyz48p59c3wmj2jln7sygb9nyd1yac-strace-5.18.drv
/nix/store/jlxvflvkidjr1vy5xb3g0y1zl85m94s3-streamripper-1.64.6.drv
/nix/store/fr91a4myszij1n4d3aabr9z81h48g74r-sway-unwrapped-1.7.drv
/nix/store/h7a9f1dhgljn3j81567qf5djwzl4vwm7-swayidle-1.7.1.drv
/nix/store/jmhf5sqsjqxi08982v5bdfq70q5jkk8c-tcpdump-4.99.1.drv
/nix/store/g6bm3ddsdqn7f0z5c4xq2dn9dp4nda0l-tesseract-3.05.00.drv
/nix/store/bc0k1vnyzqs1zb11wx8ifsw043jglc5c-tree-2.0.2.drv
/nix/store/3a635q4b6ykdj09c4n9v6ywwx5wi9lml-units-2.21.drv
/nix/store/694m695zspdax7vns69q8qipxmf7h01y-util-linux-2.38.drv
/nix/store/v6qc8i2arvgq8ziqjs99xvmhdx36xwga-v4l-utils-1.22.1.drv
/nix/store/gfgaajpnysbgjahj4sapa9blg8yjvli6-wavemon-0.9.4.drv
/nix/store/csir4f4vqjx88vr1zw4y3zszdx2qrgdz-waypipe-0.8.2.drv
/nix/store/yhdw1sl758gr0nr47crhs5vzld6z8rad-wdiff-1.2.2.drv
/nix/store/6j63ydz6bkna5ikxrhvix0zkvznq1x2w-wget-1.21.3.drv
/nix/store/f91sf253mmaj8pb12alzayzmq2pj0ilc-wl-clipboard-2.1.0.drv
/nix/store/4qx8a4r7kkb61fqnlabc8h8if7p0c3bv-wpa_supplicant-2.10.drv
/nix/store/g820ayfxdg07dq2a03c5v8aiyizgwxcn-xrdb-1.2.1.drv
/nix/store/rjg47jksbmh1cihrs6vy4gxp26gijyq9-xwayland-22.1.3.drv
/nix/store/bylw11vvnjdx1fkbjj4zbxagnpzg4vn8-zathura-with-plugins-0.4.9.drv
/nix/store/sdh17n5bji9xpb49fnd18rnjvnjvh632-zip-3.0.drv
```
Notable successful builds with large dependencies:

* `stdenvBootstrapTools.build` (native-built)
* `pkgsCross.powernv.stdenvBootstrapTools` (cross-built, from x86_64)
* `rustc` / `cargo` / `alacritty` / `broot`
* `okular` / `calibre` / `qtbase-5.15`
* `ghc-9.0.2` / `pandoc` / `nix-diff` / `nix-tree`
* `mpv` / `ffmpeg`
* `abiword`, `baresip`, `claws-mail`, `emacs-nox`, `evince`, `inkscape`, `sway-unwrapped`, `zathura`

I also successfully built `haskellPackages.purescript` by adding (not part of this PR) `dontCheck` on `haskellPackages.half`.  One out of its 20 tests fails; I know why and will fix it properly in a follow-up PR.

I've also run a successful build of `stdenv` using the `bootstrap-files` built after this PR, *with the "ugly hack" 672da43a71ebde87135646a39cd0dc11fdd7ad15 reverted*.  So once this PR merges and Hydra rebuilds the bootstrap-files I will open another PR which will simultaneously revert 672da43a71ebde87135646a39cd0dc11fdd7ad15 and add the new bootstrap-files hashes.

Pings to people who appear to have `powerpc64*` hardware: @trofi @tlaurion @minijackson @r-burns @CrystalGamma

Feedback solicited in particular:
* If the patch to vendored `gnulib`s should be restricted to `hostPlatform.isPower64` just let me know.
* If the patch should be kept somewhere other than `gnulib.passthru` let me know where.
  * `fetchpatch` can't be used because the patch is applied to several dependencies of `patchutils`.  The patch is only a tiny piece of a very large upstream commit.
