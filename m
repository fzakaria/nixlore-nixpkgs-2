From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Sat, 17 Oct 2020 19:00:17 +0000
Message-ID: <100861.c711065379@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-711065379
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`LD_DEBUG=libs Mathematica` suggests that it's looking for `libQt5XcbQpa.so`:
```
     24279:     find library=libQt5XcbQpa.so.5 [0]; searching
     24279:      search path=/nix/store/9sfmwj09ij65qnc8dgv8h56gf12b60nn-zlib-1.2.11/lib:/nix/store/vran8acwir59772hj4vscr7zribvp7l5-gcc-9.3.0-lib/lib          (RUNPATH from file /nix/store/skrn8xh6bs5ismnvcybg8di2cxxi7iw3-mathematica-12.1.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64/Mathematica)
```
This object is present at `/nix/store/qmjjvsygp3hcbwrw559fv3fh9idgmqns-mathematica-11.3.0/libexec/Mathematica/SystemFiles/Components/WSMCore/SystemModeler/SystemFiles/Libraries/Linux-x86-64/libQt5XcbQpa.so.5`. However, adding this directory to `LD_LIBRARY_PATH` then reveals further trouble:
```
$ LD_LIBRARY_PATH=/nix/store/qmjjvsygp3hcbwrw559fv3fh9idgmqns-mathematica-11.3.0/libexec/Mathematica/SystemFiles/Components/WSMCore/SystemModeler/SystemFiles/Libraries/Linux-x86-64:$LD_LIBRARY_PATH Mathematica
/nix/store/skrn8xh6bs5ismnvcybg8di2cxxi7iw3-mathematica-12.1.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64/Mathematica: error while loading shared libraries: libgthread-2.0.so.0: cannot open shared object file: No such file or directory
```
`libgthread.so` is also included in the installation; adding this directory:
```
$ LD_LIBRARY_PATH=/nix/store/qmjjvsygp3hcbwrw559fv3fh9idgmqns-mathematica-11.3.0/libexec/Mathematica/SystemFiles/Components/WSMCore/SystemModeler/SystemFiles/Libraries/Linux-x86-64:/nix/store/skrn8xh6bs5ismnvcybg8di2cxxi7iw3-mathematica-12.1.1/libexec/Mathematica/SystemFiles/Links/MIMETools/LibraryResources/Linux-x86-64:$LD_LIBRARY_PATH Mathematica
/nix/store/skrn8xh6bs5ismnvcybg8di2cxxi7iw3-mathematica-12.1.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64/Mathematica: /nix/store/qmjjvsygp3hcbwrw559fv3fh9idgmqns-mathematica-11.3.0/libexec/Mathematica/SystemFiles/Components/WSMCore/SystemModeler/SystemFiles/Libraries/Linux-x86-64/libQt5Core.so.5: version `Qt_5.11' not found (required by /nix/store/skrn8xh6bs5ismnvcybg8di2cxxi7iw3-mathematica-12.1.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64/Mathematica)
/nix/store/skrn8xh6bs5ismnvcybg8di2cxxi7iw3-mathematica-12.1.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64/Mathematica: /nix/store/qmjjvsygp3hcbwrw559fv3fh9idgmqns-mathematica-11.3.0/libexec/Mathematica/SystemFiles/Components/WSMCore/SystemModeler/SystemFiles/Libraries/Linux-x86-64/libQt5Core.so.5: version `Qt_5.11' not found (required by /nix/store/skrn8xh6bs5ismnvcybg8di2cxxi7iw3-mathematica-12.1.1/libexec/Mathematica/SystemFiles/FrontEnd/Binaries/Linux-x86-64/../../../Libraries/Linux-x86-64/Qt/lib/libQt5DBus.so.5)
```

It does appear that the derivation is doing some amount of `patchelf`ing although it's undocumented so it's quite unclear precisely what package references are patched and why.
