From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libsForQt5.quazip: 0.9.1 -> 1.1
Date: Sun, 02 May 2021 11:33:00 +0000
Message-ID: <121463.c830794960@nixpkgs.nixlore.dev>
In-Reply-To: <121463@nixpkgs.nixlore.dev>
References: <121463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121463#issuecomment-830794960
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121463` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- ideamaker
- screencloud

  10 packages built:

- gmic-qt-krita
- keepassxc
- krita
- libsForQt5.quazip (libsForQt515.quazip ,plasma5Packages.quazip)
- libsForQt512.quazip
- libsForQt514.quazip
- nomacs
- openboard
- qmapshack
- teamspeak_client

I tried nomacs and it's zip functionality (or at least, I tried to ensure I used that). Everything seems to work fine for nomacs.

Other checks:

- [x] keepassxc: runs and opens password database
- [x] gmic_krita_qt: runs, gives warning that don't appear to be related to quazip
- [x] krita: runs, crashes with segfault on shutdown (probably unrelated though?)
- [x] qmapshack: runs
- [ ] teamspeak_client: ./results/teamspeak_client/bin/ts3client: error while loading shared libraries: /nix/store/fw6542lhdfyzhkwn9d41q53gavnvmglw-quazip-1.1/lib/libquazip5.so: cannot open shared object file: No such file or directory -> should be `libquazip1-qt5.so`

Crash log krita (shutdown crash)
```
[nix-shell:~/.cache/nixpkgs-review/pr-121463]$ ./results/krita/bin/krita
qt.gui.icc: fromIccProfile: Invalid ICC profile - invalid white-point
QPngHandler: Failed to parse ICC profile
qt.gui.icc: fromIccProfile: Invalid ICC profile - invalid white-point
QPngHandler: Failed to parse ICC profile
qt.gui.icc: fromIccProfile: Invalid ICC profile - invalid white-point
QPngHandler: Failed to parse ICC profile
qt.gui.icc: fromIccProfile: Invalid ICC profile - invalid white-point
QPngHandler: Failed to parse ICC profile
qt.gui.icc: fromIccProfile: Invalid ICC profile - invalid white-point
QPngHandler: Failed to parse ICC profile
qt.gui.icc: fromIccProfile: Invalid ICC profile - invalid white-point
QPngHandler: Failed to parse ICC profile
QObject::startTimer: Timers cannot have negative intervals
/nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/krita-python-libs/krita added to PYTHONPATH
QLayout: Attempting to add QLayout "" to QWidget "", which already has a layout
qrc:/touchstrip.qml:127: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:132: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:127: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:132: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:127: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:132: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:127: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:132: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:102: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:76: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:81: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:76: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:81: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:76: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:81: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:76: TypeError: Cannot read property 'imageForButton' of null
qrc:/touchstrip.qml:81: TypeError: Cannot read property 'imageForButton' of null
Segmentation fault (core dumped)
```
Crash log krita (shutdown crash), valgrind
```
==19088== Invalid read of size 4
==19088==    at 0x73BE0E3: QString::~QString() (in /nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/libkritawidgetutils.so.20.0.0)
==19088==    by 0x73C2385: QMapNode<long long, QString>::destroySubTree() (in /nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/libkritawidgetutils.so.20.0.0)
==19088==    by 0x73C23DD: QMapNode<long long, QString>::destroySubTree() (in /nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/libkritawidgetutils.so.20.0.0)
==19088==    by 0x73C25E6: QMapData<long long, QString>::destroy() (in /nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/libkritawidgetutils.so.20.0.0)
==19088==    by 0x73C276B: QMap<long long, QString>::~QMap() (in /nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/libkritawidgetutils.so.20.0.0)
==19088==    by 0x9F5EBF5: __cxa_finalize (in /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc-2.32.so)
==19088==    by 0x73BA4E2: ??? (in /nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/libkritawidgetutils.so.20.0.0)
==19088==    by 0x400FD46: _dl_fini (in /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/ld-2.32.so)
==19088==    by 0x9F5E5E6: __run_exit_handlers (in /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc-2.32.so)
==19088==    by 0x9F5E799: exit (in /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc-2.32.so)
==19088==    by 0x9F47DF3: (below main) (in /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc-2.32.so)
==19088==  Address 0x361a25a0 is not stack'd, malloc'd or (recently) free'd
==19088== 
==19088== 
==19088== Process terminating with default action of signal 11 (SIGSEGV): dumping core
==19088==  Access not within mapped region at address 0x361A25A0
==19088==    at 0x73BE0E3: QString::~QString() (in /nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/libkritawidgetutils.so.20.0.0)
==19088==    by 0x73C2385: QMapNode<long long, QString>::destroySubTree() (in /nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/libkritawidgetutils.so.20.0.0)
==19088==    by 0x73C23DD: QMapNode<long long, QString>::destroySubTree() (in /nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/libkritawidgetutils.so.20.0.0)
==19088==    by 0x73C25E6: QMapData<long long, QString>::destroy() (in /nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/libkritawidgetutils.so.20.0.0)
==19088==    by 0x73C276B: QMap<long long, QString>::~QMap() (in /nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/libkritawidgetutils.so.20.0.0)
==19088==    by 0x9F5EBF5: __cxa_finalize (in /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc-2.32.so)
==19088==    by 0x73BA4E2: ??? (in /nix/store/4rqhrccgh54x6y8412hc8cj373whxvpg-krita-4.4.3/lib/libkritawidgetutils.so.20.0.0)
==19088==    by 0x400FD46: _dl_fini (in /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/ld-2.32.so)
==19088==    by 0x9F5E5E6: __run_exit_handlers (in /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc-2.32.so)
==19088==    by 0x9F5E799: exit (in /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc-2.32.so)
==19088==    by 0x9F47DF3: (below main) (in /nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib/libc-2.32.so)
==19088==  If you believe this happened as a result of a stack
==19088==  overflow in your program's main thread (unlikely but
==19088==  possible), you can try to increase the size of the
==19088==  main thread stack using the --main-stacksize= flag.
==19088==  The main thread stack size used in this run was 16777216.
==19088== 
==19088== HEAP SUMMARY:
==19088==     in use at exit: 17,394,950 bytes in 33,634 blocks
==19088==   total heap usage: 8,100,757 allocs, 8,067,123 frees, 3,213,587,322 bytes allocated
==19088== 
==19088== LEAK SUMMARY:
==19088==    definitely lost: 15,008 bytes in 296 blocks
==19088==    indirectly lost: 7,160,818 bytes in 10,341 blocks
==19088==      possibly lost: 1,301,632 bytes in 416 blocks
==19088==    still reachable: 8,917,492 bytes in 22,581 blocks
==19088==                       of which reachable via heuristic:
==19088==                         newarray           : 80 bytes in 2 blocks
==19088==         suppressed: 0 bytes in 0 blocks
==19088== Rerun with --leak-check=full to see details of leaked memory
==19088== 
==19088== Use --track-origins=yes to see where uninitialised values come from
==19088== For lists of detected and suppressed errors, rerun with: -s
==19088== ERROR SUMMARY: 26257 errors from 1875 contexts (suppressed: 0 from 0)
Segmentation fault (core dumped)
```
Note that I'm not using krita, and these errors / crashes seem unrelated (but maybe good to check if it was already so crashy).
