From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-leap: update to edaa634
Date: Mon, 27 Nov 2023 00:06:50 +0000
Message-ID: <260026.c1826949086@nixpkgs.nixlore.dev>
In-Reply-To: <260026@nixpkgs.nixlore.dev>
References: <260026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260026#issuecomment-1826949086
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, input-leap 2023-05-24 currently fails to build on unstable (see https://github.com/input-leap/input-leap/pull/1670):

```
error: builder for '/nix/store/5b7a772g5ndvbn61m2w2nc2rfvqird11-input-leap-unstable-2023-05-24.drv' failed with exit code 2;
       last 20 log lines:
       >       |     ~~~~~^~~~~~~~~~~~~~~~~
       > [ 84%] Linking CXX executable ../../bin/guiunittests
       > /build/source/src/lib/platform/PortalRemoteDesktop.cpp: In member function 'void inputleap::PortalRemoteDesktop::cb_session_started(GObject*, GAsyncResult*)':
       > /build/source/src/lib/platform/PortalRemoteDesktop.cpp:122:36: error: too few arguments to function 'int xdp_session_connect_to_eis(XdpSession*, GError**)'
       >   122 |     fd = xdp_session_connect_to_eis(session);
       >       |          ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
       > In file included from /nix/store/dfmxwvczf0gvhwz0n49nvi196cp6xw29-libportal-0.7.1-dev/include/libportal/portal.h:35,
       >                  from /build/source/src/./lib/platform/PortalRemoteDesktop.h:26,
       >                  from /build/source/src/lib/platform/PortalRemoteDesktop.cpp:18:
       > /nix/store/dfmxwvczf0gvhwz0n49nvi196cp6xw29-libportal-0.7.1-dev/include/libportal/remote.h:203:11: note: declared here
       >   203 | int       xdp_session_connect_to_eis    (XdpSession  *session,
       >       |           ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > make[2]: *** [src/lib/platform/CMakeFiles/platform.dir/build.make:370: src/lib/platform/CMakeFiles/platform.dir/PortalRemoteDesktop.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > [ 84%] Linking CXX executable ../../bin/input-leap
       > [ 84%] Built target guiunittests
       > make[1]: *** [CMakeFiles/Makefile2:667: src/lib/platform/CMakeFiles/platform.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 84%] Built target input-leap
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/5b7a772g5ndvbn61m2w2nc2rfvqird11-input-leap-unstable-2023-05-24.drv'.
```
