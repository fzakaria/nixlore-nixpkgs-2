From: "n-riesco" <n-riesco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: NixOS 23.05: Received signal 11 SEGV_ACCERR 7fe40a36a75a
Date: Sat, 07 Oct 2023 12:36:55 +0000
Message-ID: <259379.c1751701926@nixpkgs.nixlore.dev>
In-Reply-To: <259379@nixpkgs.nixlore.dev>
References: <259379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259379#issuecomment-1751701926
X-GitHub-Login: n-riesco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anki 2.1.61 (taken from the debug info in the `about` window):

```    
    Anki 2.1.61 (0c1eaf4c) Python 3.10.12 Qt 6.5.2 PyQt 6.5.2
    Platform: Linux-6.1.55-x86_64-with-glibc2.37
    Flags: frz=False ao=False sv=1
    Add-ons, last update check: 2023-10-07 13:08:15
    
    
    ===Add-ons (active)===
    (add-on provided name [Add-on folder, installed at, version, is config changed])
    
    
    ===IDs of active AnkiWeb add-ons===
    
    
    ===Add-ons (inactive)===
    (add-on provided name [Add-on folder, installed at, version, is config changed])
    
```

I tested the overlay for Anki 2.1.65 after encountering the issue. The issue is still present in 2.1.65.

---

More info from my machine:


```console
$ exa -Fla /nix/store/ | rg anki
.r--r--r--  2.4k root  1 Jan  1970 8wmwr491py52kqn31r89jl9gp05fnb8h-anki-pyenv-2.1.61.drv
dr-xr-xr-x     - root  1 Jan  1970 47mpgn0wjkrw50id4vp29156wpkav0jc-anki-2.1.61-doc/
dr-xr-xr-x     - root  1 Jan  1970 2433x5vhrx018q2qzanki30ssnd0gs0v-xl2tpd-1.3.18/
dr-xr-xr-x     - root  1 Jan  1970 cpkdwy89lk4fnh4mkgsiqrnnn3xcdb4z-anki-2.1.61-man/
.r--r--r--   14k root  1 Jan  1970 i0gczka5s7q8l7q7qgw47l4r0gyvad52-anki-2.1.61.drv
dr-xr-xr-x     - root  1 Jan  1970 kmdiliiv6j4d313qa5y018p960h5lndb-anki-2.1.61-man/
dr-xr-xr-x     - root  1 Jan  1970 pz0l66sp0dw550ia0l086pkxgjs1gzq3-anki-2.1.61-doc/
dr-xr-xr-x     - root  1 Jan  1970 vwdcc5q1yv9fvxn1is2qma4sr5iz15b2-anki-2.1.61/
.r--r--r--  2.3k root  1 Jan  1970 wiixyqhwvqfi9js0k695zs52hyi76b09-anki-nodemodules-2.1.61.drv
dr-xr-xr-x     - root  1 Jan  1970 zpjxj4lw9wkzkf8zl6h408ysv1y80prj-anki-2.1.61/
.r--r--r--   14k root  1 Jan  1970 zr8xrk4sq5v5bv5mh9ngd71gngillzai-anki-2.1.61.drv

$ readlink (which anki)
/nix/store/zpjxj4lw9wkzkf8zl6h408ysv1y80prj-anki-2.1.61/bin/anki

$ curl https://cache.nixos.org/zpjxj4lw9wkzkf8zl6h408ysv1y80prj.narinfo
StorePath: /nix/store/zpjxj4lw9wkzkf8zl6h408ysv1y80prj-anki-2.1.61
URL: nar/1iw0x30n2cf1mz86sw6ldmkjis1m3mnxxpnbs2iw9ck1inw3sj28.nar.xz
Compression: xz
FileHash: sha256:1iw0x30n2cf1mz86sw6ldmkjis1m3mnxxpnbs2iw9ck1inw3sj28
FileSize: 10530856
NarHash: sha256:0l6r5wkxm42f9c6jr7bc1c6514926fs45cv75m9fxlp0q62i3b4s
NarSize: 60171640
References: 054gfab8w1bsi6ibfdnhhzmz7gkgmlx6-python3.10-protobuf-4.21.12 0cgalh74gkr419hwm66c0shsqy9mhc7s-python3.10-Flask-Cors-3.0.10 1f14mgba7glw65l0j7zy80zhckdww72p-python3.10-certifi-2022.12.07 1r8q6hlv89fyqdj7brxsgxs0fp78gdw5-python3.10-markdown-3.4.3 35akn4pg0jmi6fk1pv640yhxg25a01sr-python3.10-idna-3.4 3m2iv1as9xja71q9aj4qrj91rkg00wm6-python3.10-pyqt6-sip-13.5.1 41acvmj08y0xays6dy6psa55ifdjzmqg-python3.10-itsdangerous-2.1.2 46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8 4h10b69s5lqiazxf1i9j50dnl3cv9d7w-python3.10-jsonschema-4.17.3 4kr12slm40h9285kx3gqjkc5c4n568y0-python3.10-toml-0.10.2 59h5pjif2nga0hvfpr81i87a840yrgjj-python3.10-tomli-2.0.1 59hsza8nip7zxcqd0rj09qfzaky8n7mq-python3.10-brotlicffi-1.0.9.2 5hy6a7k54z6imlx94g5bpia277xp1dp2-python3.10-PyQt6_WebEngine-6.5.0 6hyv2yddaa60ipkkb3szmlz87pajzn8s-python3.10-dbus-python-1.2.18 7scizi753r035pxcm47yhxlqcc56dwrn-qtbase-6.5.2 843dqq10jdkalr2yazaz6drx334visrb-gcc-12.2.0-lib 8wx1rajzv3r6mw3i6cqday6yy8pp99q9-python3.10-pysocks-1.7.1 90b9hl2nf2zka9vqbyi3q0nynmnmzsfz-python3.10-decorator-5.1.1 90f423nlxl1d5bzmzxvz5rs26gw1xic3-python3.10-attrs-22.2.0 9hspp4km8hx249j9plqfvrfk93gh6asf-python3.10-waitress-2.1.2 9szkk2hqxfm7z7r7yywzqjia6hnlahxg-python3.10-six-1.16.0 ah0kkj68pqxkxd1rmrq8kq2n7n5hy9xq-python3.10-chardet-5.1.0 bc45k1n0pkrdkr3xa6w84w1xhkl1kkyp-python3-3.10.12 bf7mnv9sg0bbxca1wxmr97bblryla8gk-python3.10-pyparsing-3.0.9 c9hbvxlwvaa6rlibmi1vjdldsynbrnxd-python3.10-PyQt6-6.5.2-dev ci5xl870ns88n4zyin528d5ysja7by1x-python3.10-orjson-3.8.11 ckfz7plr3jvxc6sr1rp8l2yslr3n858a-python3.10-pyrsistent-0.19.3 d3d229grcq2dxahww6wj54vqn1db54lc-python3.10-werkzeug-2.2.3 dqp6qzcw3j5b9xpxynk8wp13qz8vwayg-python3.10-markupsafe-2.1.2 f317nybnb1bci4xaxxfdaxkndka36rva-mpv-0.35.1 fizfk41ad8k4qk9wmsi19pnsp5d4ifm5-python3.10-flask-2.2.5 h9j9ff76qk97wi9bg94yx5725bf21dw5-python3.10-cffi-1.15.1 hbhxr093j85i37bz83a2iks0rr8qvv9a-python3.10-babel-2.12.1 hxqf8h7yq8d8nchhkac9lqihdqj9h0ml-python3.10-setuptools-67.4.0 hz23m4gwmd6s527yzp80hq7sbriv4qky-python3.10-beautifulsoup4-4.12.2 j5jnid3a7mpqm7d6wp0wz6jcvj9s60lv-python3.10-brotli-1.0.9 jcq5p6bxqy77d2dvd26aiqxpxad333zz-python3.10-watchdog-3.0.0 jcrh7d3lsw1ycyqjyjynai1bk7y4rx5p-python3.10-Send2Trash-1.8.1b0 la2gha4inb726zrflvif2470br1w3dy2-python3.10-soupsieve-2.4 ll1wm0vjv4irdkrkkkaznhynmcj1ii5s-python3.10-PyQt6_WebEngine-6.5.0-dev m93vs0qkgzgqknspxd0w5b5zrylywk00-python3.10-charset-normalizer-3.0.1 mf7zxz1gfml7wyrxcd7bm1zf5xx2mbng-python3.10-distro-1.8.0 nszxs72adzldd5hmyb9f01xgaxcbd6dl-python3.10-urllib3-1.26.14 nwd2gqcyc69g8044wimjmmd7hcl786w6-python3.10-colorama-0.4.6 p0f08r5grvv02pwvbybzgsdy3jcp4glh-python3.10-requests-2.29.0 p0xyaxqyfr5zz0wh8p45f48via4nja0d-python3.10-PyQt6-6.5.2 qjkdzc8khz7dhb97qfbjj5035rxf25rk-python3.10-zipp-3.15.0 rhl73gdb31445pgd4vjbr0yw6g2ph4bw-qtwayland-6.5.2 s6qx37wlsj7jmna6avpl4ixj853jlg2l-python3.10-Jinja2-3.1.2 vfbsns2ryx3lr09ix3f8d0s46qhmv5ky-python3.10-pycparser-2.21 vjff02f93byza2apr17m4yqcq9rdslvh-python3.10-importlib-metadata-6.0.0 wfcxnnvlgz6kb4q7rj0s7gmqn7syh74g-python3.10-pep517-0.13.0 xa7smbs5z61wx27mhinrg970nf42ymn5-qtdeclarative-6.5.2 y04vpn2yqjl1k5l4915avzh0vviz38dc-lame-3.100 z2ykk8bvjjd45f1dqhq7mmy6qibzz40w-python3.10-click-8.1.3 zpjxj4lw9wkzkf8zl6h408ysv1y80prj-anki-2.1.61
Deriver: i0gczka5s7q8l7q7qgw47l4r0gyvad52-anki-2.1.61.drv
Sig: cache.nixos.org-1:xvqEGX3O/2bVmbSo5oXOUSbvhc0NL7P3lrc7q42ozIcBTYzWBWGevRrvHjjLSf3A8W5tM+Tq9Xnd+SXJvjkvCQ==
```

If I'm reading the above correctly, this means I'm using Anki 2.1.61 from the NixOS cache.
