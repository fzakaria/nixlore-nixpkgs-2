From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Tue, 14 Jan 2025 04:15:36 +0000
Message-ID: <126590.c2588910161@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-2588910161
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case, `XDG_DATA_DIRS` has duplicate elements. It is possible to reduce the size of the variable, but I have not checked whether the speed affects.

This shows the duplicate count from the log for the issue above.
```
DUPLICATED COUNT    | LINE
-----------------------------------------------------
       4 | /nix/store/0kbpvhh4mjdn0qf19l7ahy10l6qy34mh-kdoctools-5.81.0/share
       4 | /nix/store/0snj6p5qxswg73lc1vxdja1vmx3nq5yc-kservice-5.81.0-bin/share
       4 | /nix/store/24lgqdbdzy31k0i2dh6s51g2ayy6cpyl-glib-2.68.2/share
       4 | /nix/store/38sk99ljlga75nl87kj8mgpqkglffar2-knotifications-5.81.0/share
       4 | /nix/store/3hhygf3h3lfyq2d074708sdv15y0xyz2-kinit-5.81.0/share
       4 | /nix/store/3wd32hm9c2kb1zhsgs0s6da84dwzjlp7-fontconfig-2.13.92-lib/share
       4 | /nix/store/41jirga9qwkzj0vbkjjpm2yvd4cnlgsm-kcoreaddons-5.81.0/share
       4 | /nix/store/5kg2qyj1sb4j2kdd4fvafa94szfxdz45-kjobwidgets-5.81.0-bin/share
       4 | /nix/store/7v092yfriljmci6q77bvd092x0wr1zsf-kconfigwidgets-5.81.0/share
       4 | /nix/store/85lckjf4lq1y4bysc9xwynbb4shq2f7q-kjobwidgets-5.81.0/share
       4 | /nix/store/brg4qvp6g6mm9bjbb2w58cic0h3abzfy-kwidgetsaddons-5.81.0/share
       4 | /nix/store/bysx68bnirjf969i02qi0h2p29xd4pk3-ktextwidgets-5.81.0/share
       4 | /nix/store/c63yahlw4mlkixfg5n35yfr5jwzvkjwi-kcoreaddons-5.81.0-bin/share
       4 | /nix/store/ccl0ki04cpvy50r8w637kqw3zx21fpva-gettext-0.21/share
       4 | /nix/store/d6lp0zdyvr6g4mnczn6qa0ri2x7cxhc0-kwindowsystem-5.81.0/share
       4 | /nix/store/f1fqfks02264sia1fajliw267mq7qa7q-kwallet-5.81.0/share
       4 | /nix/store/hbmc3zqp095i52wcrdi7asqbjbf4cj1f-kwallet-5.81.0-bin/share
       4 | /nix/store/j9082xw8f9smkcxvpzhgnc9fi4xaqirw-kbookmarks-5.81.0/share
       4 | /nix/store/k2dpla4516ddyfshq5i0zyf0zhwj4sf7-kio-5.81.0/share
       4 | /nix/store/ka16ikixx4w3vrkcga8kzs5d42mq1j5h-kiconthemes-5.81.0/share
       4 | /nix/store/minjh62a3c8arpb3p5fhp94k0g00hl3x-kitemviews-5.81.0/share
       4 | /nix/store/mlyp71cmzs6m3pjvyb5qjighxshbvrhf-kcodecs-5.81.0/share
       4 | /nix/store/p064igyn6l2b317qk6qy15mf32j3qgnq-ki18n-5.81.0/share
       4 | /nix/store/p11iq06x1ygzcivj3v9f43mwzpghwkdq-kded-5.81.0/share
       4 | /nix/store/qhsyiglibckdi1sk7chaxjddf3cmdmbf-kconfig-5.81.0/share
       4 | /nix/store/qr3mzfpj7288m4kbw0n1ycmv1pck63ap-flex-2.6.4/share
       4 | /nix/store/r2bw74x7zci7shzxq3cikww9kp1wxc6i-systemd-247.6/share
       4 | /nix/store/rxzbr34rzq0cf18w0c5qmv12ij7gs6hm-solid-5.81.0/share
       4 | /nix/store/s8yzvjfaisk2jxalrxyfwplg7ipyd33g-kauth-5.81.0/share
       4 | /nix/store/shb60mhbr5pwrhibm6x0k49rcdnkxdg9-kcompletion-5.81.0/share
       4 | /nix/store/v06hrlxskg7d3cnl8jf66p8l0paivd3k-dbus-1.12.20/share
       4 | /nix/store/v72bp1396ib7sinrqikzp93k4chp5gyn-knotifications-5.81.0-bin/share
       4 | /nix/store/w1y2rlmmw21z4sgk9wkmgarxsxhqxmyz-kservice-5.81.0/share
       4 | /nix/store/w4r4pcs5nfvyf8n8z6x8fpwyywr720a2-bison-3.7.6/share
       4 | /nix/store/whi7kw2w1z2xp30cclzyp5pnj8w79hc0-kglobalaccel-5.81.0/share
       4 | /nix/store/wql75isardmw8m94iiiqbqn9hfbv6vlw-phonon-4.11.1/share
       4 | /nix/store/xmx0k8h3rlx65kyqmllas7aasjdzdzbb-kxmlgui-5.81.0/share
       4 | /nix/store/xr6ia5gr46xxm9hn7g5z0zdffv5rq0f3-sonnet-5.81.0/share
       4 | /nix/store/zs3kk5xzmfr716zs7hjgvav343fl04mq-kdbusaddons-5.81.0/share
       3 | /nix/store/1q5syg81gafzabwa96ilm7mppxifjxmq-kpackage-5.81.0-bin/share
       3 | /nix/store/5aiw3sgx4nf5k6i9hx57k23ds3jbr64b-kirigami2-5.81.0/share
       3 | /nix/store/akdvlcqyv1wwpblgmv5a1rjs20jh8vin-knotifyconfig-5.81.0/share
       3 | /nix/store/cpidslqm1j3g8ijq2j64d0h7yv199vv4-kparts-5.81.0-bin/share
       3 | /nix/store/fl2dw73lsw7ib95lia23xwdlkpfrfy8a-kpty-5.81.0/share
       3 | /nix/store/js41k8ivxgjh7g18n7if8iw3ps5qx2xz-kparts-5.81.0/share
       3 | /nix/store/saffsxzd0iqhz8zi528njclr6f40w1j5-knewstuff-5.81.0/share
       3 | /nix/store/yq65rf6m7ldvlhkk4y3xc1m2z8l9d2rn-kpackage-5.81.0/share
       2 | /nix/store/04ljjkjpagyx5xhpfx7h9pfmvbn263h5-syntax-highlighting-5.81.0/share
       2 | /nix/store/1dc6dmxg0l6dxyrhy00d8zyj34h2xk55-kdecoration-5.21.5/share
       2 | /nix/store/1rclsyvw8wfx75mj34qzdx1ga63bcx11-kholidays-5.81.0/share
       2 | /nix/store/1zd4wxp7822ygdl271py9hfaasgvi8lc-plasma-workspace-5.21.5/share
       2 | /nix/store/33y4bdd16994c48ha3789qp92g9sz7y6-kwin-5.21.5/share
       2 | /nix/store/41q9kh3qwj120kldgqvw6bggl57zf4rf-libksysguard-5.21.5-bin/share
       2 | /nix/store/4c1mkdxc473qsrlz2q10l7yzq5lw7d0g-ktexteditor-5.81.0/share
       2 | /nix/store/4gf0y7q7s05mlwgp73flcdvp6f60m50y-krunner-5.81.0-bin/share
       2 | /nix/store/4n7s20yskwm95wvx66ilrijska5fhnym-kcmutils-5.81.0-bin/share
       2 | /nix/store/4nm908sxzsg5l47z7kzhr770dfs1pddz-libksysguard-5.21.5/share
       2 | /nix/store/5gc92fbb0lpdj7806vlvshw7ziz9s0ij-pipewire-0.3.27-lib/share
       2 | /nix/store/5vdhzplh9a63hm3lar7v7rapprlb6jwf-kjsembed-5.81.0/share
       2 | /nix/store/6dhj0i0dz9vg0xl610308kdyycgf477r-kxmlrpcclient-5.81.0/share
       2 | /nix/store/7q4xfyw3q0km8glcg2fizhl9zh3cwngy-libkscreen-5.21.5/share
       2 | /nix/store/899h6b7jbbg1lscf4k0iscl33lna4i9b-ktexteditor-5.81.0-bin/share
       2 | /nix/store/8kcs39xc97v3mhv26mi20r91qkqxbhqc-networkmanager-1.30.4/share
       2 | /nix/store/al2mh7887zzhr7zvqg3nwkz21sgs4r66-baloo-5.81.0-bin/share
       2 | /nix/store/b0cqpn7q36qmwfwn999p0wb5fkgmdb0r-kdesignerplugin-5.81.0/share
       2 | /nix/store/b2srh2ai5q4v4jh668w097jd0y2nf5fb-libqalculate-3.18.0/share
       2 | /nix/store/b462fwbk51wjbfv6i7292akj4ai5bx21-kemoticons-5.81.0-bin/share
       2 | /nix/store/bi436y7ngga6byk03d1zhv892qmxw6bz-kpeople-5.81.0/share
       2 | /nix/store/byjx4bwx2i5gqhiyph3jdng181lh47b3-breeze-qt5-5.21.5-bin/share
       2 | /nix/store/c01miwqn9h9m67llbzp37zrf7l17fypb-plasma-framework-5.81.0-bin/share
       2 | /nix/store/f7hlxy9kd153g97glxl769faqa184g0b-kfilemetadata-5.81.0/share
       2 | /nix/store/fcw6kpq402s3nrvsn72spw10qfcirs3d-kcmutils-5.81.0/share
       2 | /nix/store/fp4wnbz32wpvsy7a9zb0vyw64h595x7j-baloo-5.81.0/share
       2 | /nix/store/j7z3gzdv9pp84s2nhzi1r9hi45d7p73w-kpeople-5.81.0-bin/share
       2 | /nix/store/kbcsydpl4zkq19c3w7v1c79zcpl2pc0d-kdelibs4support-5.81.0/share
       2 | /nix/store/mkbdnynm4rh37la5dr6hy0k7d6b8q9zh-frameworkintegration-5.81.0-bin/share
       2 | /nix/store/nvbqqpg1jyai6clksqp5p658a6frdqy4-gnutls-3.7.1/share
       2 | /nix/store/nyf7h5r9wkh1ldjcbrcprhiwgpm573m6-linux-pam-1.5.1/share
       2 | /nix/store/p6qdjricj89dp5b1310g5p304g064q7j-kdesu-5.81.0/share
       2 | /nix/store/pb6fk0yiq4xcv2zpg01vqn2pbycqb7v7-kunitconversion-5.81.0/share
       2 | /nix/store/pdly1ss5gjwsm1c085h67v59cb33pyz1-iso-codes-4.6.0/share
       2 | /nix/store/phs816bz8g953zp4ihqzaqb78fqjkp34-kdeclarative-5.81.0/share
       2 | /nix/store/r49giy0ykvm1mhf3jpcam6dkh0d6w7kc-breeze-qt5-5.21.5/share
       2 | /nix/store/rmkzznv899llvpk28lmprdiqll2qpn3z-plasma-framework-5.81.0/share
       2 | /nix/store/w89m88n36klx1pa96i2g83ighng68199-kscreenlocker-5.21.5/share
       2 | /nix/store/y5hgfx1ldlfw5vhan6cmpkyh7ws3gia2-appstream-qt-0.14.3/share
       1 | /etc/profiles/per-user/nixos/share
       1 | /home/nixos/.nix-profile/share
       1 | /nix/store/0fby8nw7093138dxx4dvcjykmmzn70i4-librsvg-2.50.5/share
       1 | /nix/store/9h3p34cj0w1sak70h726dcxjzxwvvdjq-desktops/share
       1 | /nix/store/bi5q7av1qhbbbf8qh4dzdr2qcy2zbq5x-konsole-21.04.0/share
       1 | /nix/store/q7nsah4pas6k0pyy9jig32m81ycxzbji-gtk+3-3.24.27/share
       1 | /nix/store/q7nsah4pas6k0pyy9jig32m81ycxzbji-gtk+3-3.24.27/share/gsettings-schemas/gtk+3-3.24.27
       1 | /nix/store/yb0n3ff69rrxa4dd0dqc37zl93fwkzwh-gsettings-desktop-schemas-40.0/share
       1 | /nix/store/yb0n3ff69rrxa4dd0dqc37zl93fwkzwh-gsettings-desktop-schemas-40.0/share/gsettings-schemas/gsettings-desktop-schemas-40.0
       1 | /nix/var/nix/profiles/default/share
       1 | /run/current-system/sw/share
-----------------------------------------------------
     269 | TOTAL LINES
      97 | DISTINCT LINES
```

Edit: maybe qt does remove duplicates from environment, so probably no much overheads for duplicates in here.

https://github.com/qt/qtbase/blob/20a401cd9ff3d083d60fd7cea4416b8a54ee5753/src/corelib/io/qstandardpaths_unix.cpp#L385
