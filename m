From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync-v3 server doesn't seem to start
Date: Tue, 13 Dec 2022 19:04:20 +0000
Message-ID: <139728.c1349533270@nixpkgs.nixlore.dev>
In-Reply-To: <139728@nixpkgs.nixlore.dev>
References: <139728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139728#issuecomment-1349533270
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to fix it for the latest insync binary...

https://github.com/NixOS/nixpkgs/pull/205954/files

But it doesn't work, it crashes, badly
```
$ ./result/bin/insync start --no-daemon 
Segmentation fault (core dumped)
```
If I don't do these:
```
rm $out/lib/insync/libstdc++.so.6
rm $out/lib/insync/libgcc_s.so.1
```
Insync will crash with:
```
$ ./result/bin/insync start --no-daemon 
Traceback (most recent call last):
  File "insynclinux/gui/insync.py", line 19, in <module>
  File "click/core.py", line 1130, in __call__
  File "click/core.py", line 1055, in main
  File "click/core.py", line 1657, in invoke
  File "click/core.py", line 1404, in invoke
  File "click/core.py", line 760, in invoke
  File "insynclinux/gui/cli.py", line 140, in start
  File "PyInstaller/loader/pyimod03_importers.py", line 540, in exec_module
  File "idesklinux/app.py", line 12, in <module>
  File "PyInstaller/loader/pyimod03_importers.py", line 540, in exec_module
  File "idesklinux/platui_impl.py", line 7, in <module>
  File "PyInstaller/loader/pyimod03_importers.py", line 540, in exec_module
  File "PySide2/__init__.py", line 51, in <module>
  File "PySide2/__init__.py", line 21, in _setupQtDirectories
  File "PyInstaller/loader/pyimod03_importers.py", line 540, in exec_module
  File "shiboken2/__init__.py", line 27, in <module>
ImportError: /nix/store/hsk71z8admvgykn7vzjy11dfnar9f4r1-glibc-2.35-163/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/1xcww9zshhsc34wvvq7702alcn51vbrm-insync-3.8.3.50473/lib/insync/libstdc++.so.6)
[353108] Failed to execute script insync
```
Something about GLIBC_2.36, while nixos is still at glibc 2.35.

But it shouldn't be a issue, otherwise insync would only work for distro that is glibc 2.35...

Hope it gives some hints, if anyone wants to continue from here, feel free!
