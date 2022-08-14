From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: remove nss from LD_LIBRARY_PATH
Date: Sun, 14 Aug 2022 13:21:07 +0000
Message-ID: <186603.c1214376462@nixpkgs.nixlore.dev>
In-Reply-To: <186603@nixpkgs.nixlore.dev>
References: <186603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186603#issuecomment-1214376462
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the list of libraries in the binary's DT_NEEDED:
```
libffmpeg.so libdl.so.2 libpthread.so.0 libgobject-2.0.so.0 libglib-2.0.so.0 libxshmfence.so.1 libgio-2.0.so.0 libnss3.so libnssutil3.so libsmime3.so libnspr4.so libatk-1.0.so.0 libatk-bridge-2.0.so.0 libdbus-1.so.3 libdrm.so.2 libgdk_pixbuf-2.0.so.0 libgtk-3.so.0 libgdk-3.so.0 libpango-1.0.so.0 libcairo.so.2 libm.so.6 libX11.so.6 libXcomposite.so.1 libXdamage.so.1 libXext.so.6 libXfixes.so.3 libXrandr.so.2 libexpat.so.1 libxcb.so.1 libxkbcommon.so.0 libgbm.so.1 libasound.so.2 libatspi.so.0 libcups.so.2 libgcc_s.so.1 libc.so.6 ld-linux-x86-64.so.2
```

Removing these from LD_LIBRARY_PATH works fine since they're in DT_RUNPATH. So we're left with this list:

```nix
{
  libPath = lib.makeLibraryPath [
    systemd
    libpulseaudio
    mesa
    stdenv.cc.cc
    fontconfig
    freetype
    libnotify
    libuuid
    libXcursor
    libXi
    libXrender
    libXtst
    libXScrnSaver
    libappindicator-gtk3
    libdbusmenu
  ];
}
```

Now, moving e.g. `libXScrnSaver` (`libXss.so`) from this list into `runtimeDependencies` does add it to DT_RUNPATH, but Discord can't find it:

```
   1465350:	find library=libXss.so.1 [0]; searching
   1465350:	 search path=/nix/store/yzycn28101y9v6disd23r86g1q3n4dsj-systemd-251.3/lib:/nix/store/zkrgzrs5bp7kvzwcmcdms1nmsg78jhcf-libpulseaudio-15.0/lib		(LD_LIBRARY_PATH)
   1465350:	  trying file=/nix/store/yzycn28101y9v6disd23r86g1q3n4dsj-systemd-251.3/lib/libXss.so.1
   1465350:	  trying file=/nix/store/zkrgzrs5bp7kvzwcmcdms1nmsg78jhcf-libpulseaudio-15.0/lib/libXss.so.1
   1465350:	 search path=/nix/store/mc6psgnz288myqm8crkfgng1qmr5jxps-mesa-22.1.4/lib		(RUNPATH from file /nix/store/lw755c6c569mj8j8d7pmss4ji7wwm6pc-discord-0.0.18/opt/Discord/.Discord-wrapped --type=renderer --autoplay-policy=no-user-gesture-required --field-trial-handle=6789767292745990645,3035419175128432407,131072 --disable-features=CookiesWithoutSameSiteMustBeSecure,HardwareMediaKeyHandling,MediaSessionService,SameSiteByDefaultCookies,SpareRendererForSitePerProcess,WinRetrieveSuggestionsOnlyOnDemand --lang=en-GB --enable-crash-reporter=0e9807eb-240d-4222-9a42-fa9843711970,no_channel --global-crash-keys=0e9807eb-240d-4222-9a42-fa9843711970,no_channel,_companyName=Discord Inc.,_productName=Discord,_version=0.0.18 --app-path=/nix/store/lw755c6c569mj8j8d7pmss4ji7wwm6pc-discord-0.0.18/opt/Discord/resources/app.asar --no-sandbox --no-zygote --num-raster-threads=4 --enable-main-frame-before-activation --renderer-client-id=7 --no-v8-untrusted-code-mitigations --shared-files=v8_context_snapshot_data:100 --enable-node-leakage-in-renderers)
   1465350:	  trying file=/nix/store/mc6psgnz288myqm8crkfgng1qmr5jxps-mesa-22.1.4/lib/libXss.so.1
   1465350:	 search path=/nix/store/k2a429wpxgfwp4jaacl9iaqw4kxqjaxa-gcc-11.3.0-lib/lib:/nix/store/fd14cz2q36z1q6l81qbwbz6612hml4cr-fontconfig-2.14.0-lib/lib:/nix/store/4iw2i98n6p677qm9gj0q3gbhsxcn6gdc-freetype-2.12.1/lib:/nix/store/0388rws90ml8cpdn344l7ygb6mvg5gvn-libnotify-0.8.1/lib:/nix/store/f9sigb5yib1lv3anbgfgvx02v6yvc6xw-util-linux-minimal-2.38-lib/lib:/nix/store/7mlcmhcwhq1x5j0lrx58b2li24wh0lgl-libXcursor-1.2.0/lib:/nix/store/63wnizl0gpn86dphc0lr5qrgqk85rd8n-libXi-1.8/lib:/nix/store/zi7d3ib6aby73pjy5ynlzdd3z45cbz8x-libXrender-0.9.10/lib:/nix/store/s3mqnlv1knwrj51yhfxfy2g8bnrpqkqd-libXtst-1.2.3/lib:/nix/store/b3dhs8jq7sim6wzixxfrb6gwyhmh44i4-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib:/nix/store/gy0a0qg0911k5wya3wdmkjw7q52x7l1g-libdbusmenu-glib-16.04.0/lib		(LD_LIBRARY_PATH)
   1465350:	  trying file=/nix/store/k2a429wpxgfwp4jaacl9iaqw4kxqjaxa-gcc-11.3.0-lib/lib/libXss.so.1
   1465350:	  trying file=/nix/store/fd14cz2q36z1q6l81qbwbz6612hml4cr-fontconfig-2.14.0-lib/lib/libXss.so.1
   1465350:	  trying file=/nix/store/4iw2i98n6p677qm9gj0q3gbhsxcn6gdc-freetype-2.12.1/lib/libXss.so.1
   1465350:	  trying file=/nix/store/0388rws90ml8cpdn344l7ygb6mvg5gvn-libnotify-0.8.1/lib/libXss.so.1
   1465350:	  trying file=/nix/store/f9sigb5yib1lv3anbgfgvx02v6yvc6xw-util-linux-minimal-2.38-lib/lib/libXss.so.1
   1465350:	  trying file=/nix/store/7mlcmhcwhq1x5j0lrx58b2li24wh0lgl-libXcursor-1.2.0/lib/libXss.so.1
   1465350:	  trying file=/nix/store/63wnizl0gpn86dphc0lr5qrgqk85rd8n-libXi-1.8/lib/libXss.so.1
   1465350:	  trying file=/nix/store/zi7d3ib6aby73pjy5ynlzdd3z45cbz8x-libXrender-0.9.10/lib/libXss.so.1
   1465350:	  trying file=/nix/store/s3mqnlv1knwrj51yhfxfy2g8bnrpqkqd-libXtst-1.2.3/lib/libXss.so.1
   1465350:	  trying file=/nix/store/b3dhs8jq7sim6wzixxfrb6gwyhmh44i4-libappindicator-gtk3-12.10.1+20.10.20200706.1/lib/libXss.so.1
   1465350:	  trying file=/nix/store/gy0a0qg0911k5wya3wdmkjw7q52x7l1g-libdbusmenu-glib-16.04.0/lib/libXss.so.1
   1465350:	 search path=/nix/store/lw755c6c569mj8j8d7pmss4ji7wwm6pc-discord-0.0.18/opt/Discord		(RUNPATH from file /nix/store/lw755c6c569mj8j8d7pmss4ji7wwm6pc-discord-0.0.18/opt/Discord/.Discord-wrapped --type=renderer --autoplay-policy=no-user-gesture-required --field-trial-handle=6789767292745990645,3035419175128432407,131072 --disable-features=CookiesWithoutSameSiteMustBeSecure,HardwareMediaKeyHandling,MediaSessionService,SameSiteByDefaultCookies,SpareRendererForSitePerProcess,WinRetrieveSuggestionsOnlyOnDemand --lang=en-GB --enable-crash-reporter=0e9807eb-240d-4222-9a42-fa9843711970,no_channel --global-crash-keys=0e9807eb-240d-4222-9a42-fa9843711970,no_channel,_companyName=Discord Inc.,_productName=Discord,_version=0.0.18 --app-path=/nix/store/lw755c6c569mj8j8d7pmss4ji7wwm6pc-discord-0.0.18/opt/Discord/resources/app.asar --no-sandbox --no-zygote --num-raster-threads=4 --enable-main-frame-before-activation --renderer-client-id=7 --no-v8-untrusted-code-mitigations --shared-files=v8_context_snapshot_data:100 --enable-node-leakage-in-renderers)
   1465350:	  trying file=/nix/store/lw755c6c569mj8j8d7pmss4ji7wwm6pc-discord-0.0.18/opt/Discord/libXss.so.1
   1465350:	 search path=/nix/store/cqq3lr1q968d4z6r1pjps3bczsnf5637-sane-config/lib/sane		(LD_LIBRARY_PATH)
   1465350:	  trying file=/nix/store/cqq3lr1q968d4z6r1pjps3bczsnf5637-sane-config/lib/sane/libXss.so.1
   1465350:	 search path=/home/n/.config/discord/0.0.18/modules/discord_voice		(RUNPATH from file /home/n/.config/discord/0.0.18/modules/discord_voice/discord_voice.node)
   1465350:	  trying file=/home/n/.config/discord/0.0.18/modules/discord_voice/libXss.so.1
   1465350:	 search cache=/nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/etc/ld.so.cache
   1465350:	 search path=/nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib		(system search path)
   1465350:	  trying file=/nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libXss.so.1
```

Any idea what's happening here? In particular, the `RUNPATH from file .../.Discord-wrapped ...` lines look suspicious to me:
- what are the command-line arguments doing there?
- why are there multiple lines with the same "file" but different RUNPATHs?
- the actual DT_RUNPATH of `/nix/store/lw755c6c569mj8j8d7pmss4ji7wwm6pc-discord-0.0.18/opt/Discord/.Discord-wrapped` is
  ```
  /nix/store/1gkfsv7hq3qh6hrd005dm35c9f8vb3cm-libXScrnSaver-1.2.3/lib:/nix/store/lw755c6c569mj8j8d7pmss4ji7wwm6pc-discord-0.0.18/opt/Discord:/nix/store/x5v066skgv1gbl8xvrkd5kq230fg2pfi-glib-2.72.3/lib:/nix/store/m8fgyi78gghj6nh5ilv3l4cvn6cg126r-libxshmfence-1.3/lib:/nix/store/13qzqgna34fpkjc54j1m31m6k8l6syc1-nss-3.68.4/lib:/nix/store/xjgpxn1da7rqpfi10wxymdph1sm6ixhq-nspr-4.34/lib:/nix/store/v687v0spicjn6pnxbhz0731nam84zy6g-atk-2.38.0/lib:/nix/store/xp657l3m07gsypcw10hqdhv1hjvsfp6c-at-spi2-atk-2.38.0/lib:/nix/store/0zs6d6hkmb8z32z2q8f60qv0hx39ql66-dbus-1.14.0-lib/lib:/nix/store/h3ligmwrcnc2yl744zsjzwnj90m6xdz5-libdrm-2.4.112/lib:/nix/store/qasrb8sg5pv4lprcz5pizshh4n8q76rn-gdk-pixbuf-2.42.8/lib:/nix/store/gwcin68bsqs5m2gqzl6x9ckbg05kgr1y-gtk+3-3.24.34/lib:/nix/store/m28jcaakf88yychb18v9016pf5ffhr2v-pango-1.50.8/lib:/nix/store/l3a3z4vi01k588akbiphnrmmj5fmidqm-cairo-1.16.0/lib:/nix/store/5xf8637nb0gwwr773h71d9iv4bm75lmd-libX11-1.7.2/lib:/nix/store/7a514cn3j0h4k7bip1jv23bfhapyvja0-libXcomposite-0.4.5/lib:/nix/store/idj0d2nk9rwdyy7kcwmavbafxyyf420j-libXdamage-1.1.5/lib:/nix/store/5r9jxa0mrrhhciq6ppx372rd4qgrzzkj-libXext-1.3.4/lib:/nix/store/k1n144bxqr8bfbbmzykglw4bxsidr0z7-libXfixes-6.0.0/lib:/nix/store/l12q7ljpbkpyfml50v2bf8nlp8q5cmv5-libXrandr-1.5.2/lib:/nix/store/0xrc4882jv4773yjq39acvg1sxc8x3sd-expat-2.4.8/lib:/nix/store/zjim3n0dph3zmc6nfbcsldfr3fj4ii19-libxcb-1.14/lib:/nix/store/35d0c097rghpi86dn43yv3px2dx4ddvb-libxkbcommon-1.4.1/lib:/nix/store/mc6psgnz288myqm8crkfgng1qmr5jxps-mesa-22.1.4/lib:/nix/store/zn4cxlhgp70kgkhgfqp8hi7yb8jnmyfb-alsa-lib-1.2.7.2/lib:/nix/store/bgfrs806zi7vnzbr4i25x1mj5j2vwwld-at-spi2-core-2.44.1/lib:/nix/store/01myciyndc8qi16f1j9y0ixsnncb4rk1-cups-2.4.2-lib/lib
  ```
  which is not what's reported here.

Same exact thing happens with `--force-rpath` except with DT_RPATH instead of DT_RUNPATH.
