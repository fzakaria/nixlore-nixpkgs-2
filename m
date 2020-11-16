From: "DKurilo" <DKurilo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireshark on MacOS
Date: Mon, 16 Nov 2020 02:42:37 +0000
Message-ID: <103944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103944
X-GitHub-Login: DKurilo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed wireshark on MacOS with
```
$ nix-env -iA nixpkgs.wireshark-cli
installing 'wireshark-cli-3.4.0'
```
Now when I'm trying to start it from UI it's not starting UI and I need to close it with force quit.
When I run it from bash with `-D` I see:
```
$ ./Wireshark -D
21:33:17.456  Capture Msg  Capture Interface List ...
21:33:17.456  Capture Dbg  sync_interface_list_open
21:33:17.460  Capture Dbg  sync_pipe_open_command
21:33:17.530  Capture Dbg  read 3 indicator: S empty value
21:33:17.531  Capture Dbg  sync_pipe_wait_for_child: wait till child closed
21:33:17.531  Capture Dbg  sync_pipe_wait_for_child: capture child closed after 0.000s
21:33:17.531  Capture Msg  Loading External Capture Interface List ...
21:33:17.532  Capture Dbg  spawn_sync: '/nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/androiddump' '--extcap-interfaces' '--extcap-version=3.4'
21:33:17.532  Capture Dbg  spawn_sync: '/nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/randpktdump' '--extcap-interfaces' '--extcap-version=3.4'
21:33:17.532  Capture Dbg  spawn_sync: '/nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/ciscodump' '--extcap-interfaces' '--extcap-version=3.4'
21:33:17.533  Capture Dbg  spawn_sync: '/nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/udpdump' '--extcap-interfaces' '--extcap-version=3.4'
21:33:17.533  Capture Dbg  spawn_sync: '/nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/sshdump' '--extcap-interfaces' '--extcap-version=3.4'
dyld: Library not loaded: libwiretap.11.dylib
  Referenced from: /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/androiddump
  Reason: image not found
21:33:17.537  Capture Dbg  /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/androiddump finished in 4.818ms
dyld: Library not loaded: libwsutil.12.dylib
  Referenced from: /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/ciscodump
  Reason: image not found
21:33:17.537  Capture Dbg  spawn_sync: '/nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/androiddump' '--extcap-interfaces'
21:33:17.537  Capture Dbg  /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/ciscodump finished in 5.022ms
dyld: Library not loaded: libwiretap.11.dylib
  Referenced from: /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/randpktdump
  Reason: image not found
21:33:17.537  Capture Dbg  spawn_sync: '/nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/ciscodump' '--extcap-interfaces'
21:33:17.537  Capture Dbg  /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/randpktdump finished in 5.508ms
dyld: Library not loaded: libwsutil.12.dylib
  Referenced from: /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/udpdump
  Reason: image not found
21:33:17.538  Capture Dbg  /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/udpdump finished in 4.393ms
21:33:17.538  Capture Dbg  spawn_sync: '/nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/udpdump' '--extcap-interfaces'
21:33:17.538  Capture Dbg  spawn_sync: '/nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/randpktdump' '--extcap-interfaces'
dyld: Library not loaded: libwsutil.12.dylib
  Referenced from: /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/sshdump
  Reason: image not found
21:33:17.538  Capture Dbg  /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/sshdump finished in 4.830ms
21:33:17.538  Capture Dbg  spawn_sync: '/nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/sshdump' '--extcap-interfaces'
dyld: Library not loaded: libwiretap.11.dylib
  Referenced from: /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/androiddump
  Reason: image not found
21:33:17.540  Capture Dbg  /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/androiddump finished in 3.607ms
dyld: Library not loaded: libwsutil.12.dylib
  Referenced from: /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/ciscodump
  Reason: image not found
21:33:17.541  Capture Dbg  /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/ciscodump finished in 3.686ms
dyld: Library not loaded: libwsutil.12.dylib
  Referenced from: /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/udpdump
  Reason: image not found
21:33:17.541  Capture Dbg  /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/udpdump finished in 3.545ms
dyld: Library not loaded: libwiretap.11.dylib
  Referenced from: /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/randpktdump
  Reason: image not found
21:33:17.541  Capture Dbg  /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/randpktdump finished in 3.507ms
dyld: Library not loaded: libwsutil.12.dylib
  Referenced from: /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/sshdump
  Reason: image not found
21:33:17.542  Capture Dbg  /nix/store/z9n7zx7m6hymivhn0k4l4n3id0l5hapc-wireshark-qt-3.4.0/Applications/Wireshark.app/Contents/MacOS/extcap/sshdump finished in 3.731ms
21:33:17.542  Capture Dbg  extcap: completed discovery of 5 tools in 10.977ms
1. en0 (Wi-Fi)
2. awdl0
3. llw0
4. utun0
5. utun1
6. en5
7. lo0 (Loopback)
8. bridge0 (Thunderbolt Bridge)
9. en1 (Thunderbolt 1)
10. en2 (Thunderbolt 2)
11. en3 (Thunderbolt 3)
12. en4 (Thunderbolt 4)
13. gif0
14. stf0
15. ap1
```
So looks like it can't find lib directory.
```
$ ls ~/.nix-profile/lib/
dia				libboost_thread.dylib		libnixstore.dylib		libwireshark.14.dylib		libwiretap.11.dylib		libwsutil.12.dylib		wireshark
libboost_context.dylib		libnixexpr.dylib		libnixutil.dylib		libwireshark.dylib		libwiretap.dylib		libwsutil.dylib
libboost_system.dylib		libnixmain.dylib		libwireshark.14.0.0.dylib	libwiretap.11.0.0.dylib		libwsutil.12.0.0.dylib		pkgconfig
```
MacOS version is Big Sur
I'm junior nixpkgs user, so it's possible that I do something wrong. In this case can you please tell me what I need to do to make it working.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103944
