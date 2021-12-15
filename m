From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Wed, 15 Dec 2021 00:09:55 +0000
Message-ID: <150595.c994157029@nixpkgs.nixlore.dev>
In-Reply-To: <150595@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#issuecomment-994157029
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On linux, qgis-unwrapped currently fails with:

```
error: builder for '/nix/store/gk8mdaw5h55k4yagcjp8arrb5q95xbrj-qgis-unwrapped-3.16.14.drv' failed with exit code 1;
       last 10 log lines:
       > [2780/5436] Generating gui/sip_guipart0.cpp, gui/sip_guipart1.cpp, gui/sip_guipart2.cpp, gui/sip_guipart3.cpp, gui/sip_guipart4.cpp, gui/sip_guipart5.cpp, gui/sip_guipart6.cpp, gui/sip_guipart7.cpp, gui/sip_guipart8.cpp, gui/sip_guipart9.cpp, gui/sip_guipart10.cpp/sip_corepart10.cppip_analysispart8.cpp, analysis/sip_analysispart9.cpp, analysis/sip_analysispart10.cpp
       > FAILED: python/gui/sip_guipart0.cpp python/gui/sip_guipart1.cpp python/gui/sip_guipart2.cpp python/gui/sip_guipart3.cpp python/gui/sip_guipart4.cpp python/gui/sip_guipart5.cpp python/gui/sip_guipart6.cpp python/gui/sip_guipart7.cpp python/gui/sip_guipart8.cpp python/gui/sip_guipart9.cpp python/gui/sip_guipart10.cpp /build/source/build/python/gui/sip_guipart0.cpp /build/source/build/python/gui/sip_guipart1.cpp /build/source/build/python/gui/sip_guipart2.cpp /build/source/build/python/gui/sip_guipart3.cpp /build/source/build/python/gui/sip_guipart4.cpp /build/source/build/python/gui/sip_guipart5.cpp /build/source/build/python/gui/sip_guipart6.cpp /build/source/build/python/gui/sip_guipart7.cpp /build/source/build/python/gui/sip_guipart8.cpp /build/source/build/python/gui/sip_guipart9.cpp /build/source/build/python/gui/sip_guipart10.cpp
       > cd /build/source/build/python && /nix/store/q2lj6pxd6sn75fa9pjx9x3jpgxnr6zld-cmake-3.21.2/bin/cmake -E echo && /nix/store/q2lj6pxd6sn75fa9pjx9x3jpgxnr6zld-cmake-3.21.2/bin/cmake -E touch /build/source/build/python/gui/sip_guipart0.cpp /build/source/build/python/gui/sip_guipart1.cpp /build/source/build/python/gui/sip_guipart2.cpp /build/source/build/python/gui/sip_guipart3.cpp /build/source/build/python/gui/sip_guipart4.cpp /build/source/build/python/gui/sip_guipart5.cpp /build/source/build/python/gui/sip_guipart6.cpp /build/source/build/python/gui/sip_guipart7.cpp /build/source/build/python/gui/sip_guipart8.cpp /build/source/build/python/gui/sip_guipart9.cpp /build/source/build/python/gui/sip_guipart10.cpp && /nix/store/kp9dpdpgf1gd3r9z33r7zfy49qjdxwmw-python3.9-sip-4.19.25/bin/sip -w -e -x ANDROID -x ARM -x MOBILITY_LOCATION -x VECTOR_MAPPED_TYPE -n PyQt5.sip -t Qt_5_15_0 -t WS_X11 -g -o -a /build/source/build/python/qgis.gui.api -n PyQt5.sip -y /build/source/build/output/python/qgis/_gui.pyi -I /nix/store/1dz6hmnlx15qwcqd4bvwa71qzalagzxg-python3.9-qscintilla-2.13.1/share/sip/PyQt5 -j 11 -c /build/source/build/python/gui -I /build/source/build/python/gui -I /nix/store/knynibwmvj63w0ak6w307dwd4nhcd1d7-python3.9-PyQt5-5.15.4/lib/python3.9/site-packages/PyQt5/bindings -I /build/source/python /build/source/build/python/gui/gui.sip
       >
       > sip: Unable to find file "Qsci/qscimod5.sip"
       > [2782/5436] Generating analysis/sip_analysispart0.cpp, analysis/sip_analysispart1.cpp, analysis/sip_analysispart2.cpp, analysis/sip_analysispart3.cpp, analysis/sip_analysispart4.cpp, analysis/sip_analysispart5.cpp, analysis/sip_analysispart6.cpp, analysis/sip_analysispart7.cpp, analysis/sip_analysispart8.cpp, analysis/sip_analysispart9.cpp, analysis/sip_analysispart10.cpp
       >
       > [2783/5436] Generating core/sip_corepart0.cpp, core/sip_corepart1.cpp, core/sip_corepart2.cpp, core/sip_corepart3.cpp, core/sip_corepart4.cpp, core/sip_corepart5.cpp, core/sip_corepart6.cpp, core/sip_corepart7.cpp, core/sip_corepart8.cpp, core/sip_corepart9.cpp, core/sip_corepart10.cpp
       >
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/gk8mdaw5h55k4yagcjp8arrb5q95xbrj-qgis-unwrapped-3.16.14.drv'.
error: 1 dependencies of derivation '/nix/store/9z141mkxg1wdi84arxdd2yxmz474phf7-qgis-3.16.14.drv' failed to build
```

Revisions to address the QGIS package should probably be done alongside #150286
