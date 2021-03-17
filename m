From: "kubek2k" <kubek2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: adding ability to disable X11 support
Date: Wed, 17 Mar 2021 20:13:43 +0000
Message-ID: <116301.c801411731@nixpkgs.nixlore.dev>
In-Reply-To: <116301@nixpkgs.nixlore.dev>
References: <116301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116301#issuecomment-801411731
X-GitHub-Login: kubek2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda finally found some time to test your solution, and it appears to be working (ie: you don't have to pass a flag `--without-x` to the build to totally remove X deps:
```
bash-4.4# nix-store -qR $(nix-build -E 'with (import /nixpkgs {}); imagemagick.override { libX11 = null; libXext = null; libXt = null; librsvg = librsvg.override { cairo = cairo.override { x11Support = false; }; pango = (pango.overrideAttrs ( oldAttrs: { mesonFlags = ["-Dgtk_doc=false" "-Dxft=disabled"]; outputs = ["bin" "dev" "out"]; })).override { x11Support = false; cairo = cairo.override { x11Support = false; }; }; }; }')
/nix/store/v2avc9rsmrjry50ivm52glhc4rj5ppsv-dejavu-fonts-minimal-2.37
/nix/store/0c8qm5kv55jr2cza5an1vfv7gi7yq8j8-fontconfig-2.13.92
/nix/store/a8sjzh4lyd9fakbsvbi7gmpnfyasj7hy-libunistring-0.9.10
/nix/store/am4r5prrmr0ydz3ksrn31wra293vsnz4-libidn2-2.3.0
/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37
/nix/store/0cybwb4bqil654x46nnbhfg26lni4h5c-bzip2-1.0.6.0.1
/nix/store/1srmyg1a8cxqwd0hd24rj6kw4lqd61yq-zlib-1.2.11
/nix/store/4clrialdn6i2w6gdsrbpy76qvgdq20vl-pcre-8.44
/nix/store/6hcqnys5sii21xi821f8yg7mvj7cx5dl-util-linux-2.36.1
/nix/store/b7ms1xiy6m51xkw6qk1z0qwhxgnwplkv-libffi-3.3
/nix/store/wm8aiqpj09xlw1h7cqgsiv0m96qn1mww-libselinux-3.0
/nix/store/0dvdaqxzvm3qasifkrfcqykckgh7abwz-glib-2.66.4
/nix/store/68fzwlgvpg00zq8w4n6dg8bmcwyh91ls-libpng-apng-1.6.37
/nix/store/fw7djzcdfnwggfg9d4lq016vbb521z93-freetype-2.10.4
/nix/store/rk30zwdai5ch2as0yqk36jliinxabb1v-expat-2.2.10
/nix/store/1aw2hxixwa9d1bsnfirpngc32khd8y6s-fontconfig-2.13.92-lib
/nix/store/26j95559973ymp25z5x7jy8mbwjmjpqr-libdatrie-2019-12-20-lib
/nix/store/a1rqznw74f3la8g3hwk31v9x0skl07wr-attr-2.4.48
/nix/store/42rhxib7kw797wq8a715qyzfqakz8g36-acl-2.2.53
/nix/store/6nzyfx921hg2j4i45xv6rklw5f18vvgd-libjpeg-turbo-2.0.6
/nix/store/8nxvl94y69nsi0bc5glzakpmd1v755k2-xz-5.2.5
/nix/store/z5l2fm9byiz5yr82iznkv2rynr85ajnv-gcc-10.2.0-lib
/nix/store/dnjbcvnv6q10qxphqiqkpfn13azs4972-libtiff-4.1.0
/nix/store/4ldkgpl1b6c4jds4ypw96ahgj607gqp0-gdk-pixbuf-2.42.2
/nix/store/jc9y52i696hv2l02vyf9mnfk453gqfaq-numactl-2.0.14
/nix/store/4mh04cbydvzm5ckh58lnsagb0b96qr94-x265-3.4
/nix/store/57nccdgg6777jgg6hzjnrrblis2wpf5j-openexr-2.5.3
/nix/store/78q6r0zmv4bqbw7h42fkkz69qll7sqzj-djvulibre-3.5.27
/nix/store/a8v7bhvbhx8z0v82hnnb9chclcqvqgaj-lcms2-2.12
/nix/store/7in29kvcj9k1n34l3075skqz783w59x2-openjpeg-2.4.0
/nix/store/8ksz4gml5094f8xmvzdrhdnpz977m4ng-pixman-0.38.4
/nix/store/8zfgyg92k764sgbyk102ckiq0h7096ai-cairo-1.16.0
/nix/store/f2x89xxh6arrh1aqmw1kvhd3kjwjvh7v-giflib-5.2.1
/nix/store/p7c5clzl2zlrvfjqa9mshm5kk0gf69w4-libwebp-1.1.0
/nix/store/w21pgi6691202iafl0cnr7hk6wvvdz3n-coreutils-8.32
/nix/store/x1b2xssir8y0282i7qmfqdl3vy717sl1-libxml2-2.9.10
/nix/store/bw867a9n20b7hgfxmzzfh4qf5fkh130k-fribidi-1.0.10
/nix/store/v65zx8a7snnm14ghmmhqswyxl9ybnyzr-graphite2-1.3.14
/nix/store/hz3p6d5qnj3xq5m3bvprp7ylfjs411ns-harfbuzz-2.7.4
/nix/store/nqxgzzy2qq1v7jyihvasc026nf9myr5j-libthai-0.1.28
/nix/store/a0a3shwppi452w20da7jpw0lwy1dgfr4-pango-1.47.0
/nix/store/xx6gjb1wsi578rx2ykf9xh6px6fvqvnc-librsvg-2.50.1
/nix/store/a0rsi561hz0ni5v3c804jdkkzay4wawg-libaom-2.0.2
/nix/store/cr5wyff7v8mjrqcqh4lfyi2ii2hy85lp-rav1e-0.4.0
/nix/store/kya9n6axk418sg5f4y1k3g5nz5m8lq7g-dav1d-0.8.1
/nix/store/ywq8cbq1dv2l9vc2wvb68xm4m3mfxcjs-libde265-1.0.8
/nix/store/yjblricviwvgam5zv1far12vqj8mi9l3-libheif-1.11.0
/nix/store/97rzr8026il1lxavkdic8py37zlndjpb-imagemagick-7.0.10-61
```

therefore my PR probably has little sense.
