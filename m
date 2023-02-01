From: "mikelygee" <mikelygee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gmic:_3.1.6_=E2=86=92_3.2.0?=
Date: Wed, 01 Feb 2023 02:20:54 +0000
Message-ID: <211600.c1411356109@nixpkgs.nixlore.dev>
In-Reply-To: <211600@nixpkgs.nixlore.dev>
References: <211600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211600#issuecomment-1411356109
X-GitHub-Login: mikelygee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where this is at. I'm still unable to build gmic-qt on unstable:
```error: builder for '/nix/store/b5iql7a1ydaxnsx3p94i9r3i4n326cp9-gmic-qt-3.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > /build/source/src/HeadlessProcessor.cpp:154:22: error: no matching function for call to 'gmic_library::gmic_list<float>::assign()'
       >   154 |   _gmicImages->assign();
       >       |   ~~~~~~~~~~~~~~~~~~~^~
       > In file included from /build/source/src/HeadlessProcessor.cpp:43:
       > /nix/store/g7iknz0kv5a999pn7dlyqsjqhaswcr5d-gmic-3.2.0-dev/include/gmic.h:151:19: note: candidate: 'gmic_library::gmic_list<T>& gmic_library::gmic_list<T>::assign(unsigned int) [with T = float]'
       >   151 |     gmic_list<T>& assign(const unsigned int n);
       >       |                   ^~~~~~
       > /nix/store/g7iknz0kv5a999pn7dlyqsjqhaswcr5d-gmic-3.2.0-dev/include/gmic.h:151:19: note:   candidate expects 1 argument, 0 provided
       > [62/96] Building CXX object CMakeFiles/gmic_qt.dir/src/KeypointList.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/b5iql7a1ydaxnsx3p94i9r3i4n326cp9-gmic-qt-3.2.0.drv'.
```
Is this the same issue?
