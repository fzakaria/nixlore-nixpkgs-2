From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal 1.8.0 crashing (under Sway?)
Date: Wed, 21 Oct 2020 23:25:53 +0000
Message-ID: <101297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101297
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I noticed that Firefox screensharing wasn't working, despite https://github.com/NixOS/nixpkgs/pull/84233 and my system being configured properly.

Later, I noticed that file uploads were also broken (because the file dialog was not presenting).

Finally later I noticed something coredumping a lot. Turns out it was `xdg-desktop-portal`.

(Note, I ALSO had issues with `/run/user/1000/doc` being mounted ahead of time by some other unit, when `xdg-document-portal` was expecting to handle the mount.)

```
           PID: 31232 (.xdg-desktop-po)
           UID: 1000 (cole)
           GID: 1000 (cole)
        Signal: 11 (SEGV)
     Timestamp: Wed 2020-10-21 16:19:24 PDT (9s ago)
  Command Line: /nix/store/9qbfra5ab43h8kxsdcp4vn8lzh0j5vpn-xdg-desktop-portal-1.8.0/libexec/xdg-desktop-portal
    Executable: /nix/store/9qbfra5ab43h8kxsdcp4vn8lzh0j5vpn-xdg-desktop-portal-1.8.0/libexec/.xdg-desktop-portal-wrapped
 Control Group: /user.slice/user-1000.slice/session-1.scope
          Unit: session-1.scope
         Slice: user-1000.slice
       Session: 1
     Owner UID: 1000 (cole)
       Boot ID: 8b425569d10445f89a268e762876be97
    Machine ID: 17796969210f4298a4d3f91179b0ed70
      Hostname: slynux
       Storage: /var/lib/systemd/coredump/core.\x2exdg-desktop-po.1000.8b425569d10445f89a268e762876be97.31232.1603322364000000000000.lz4
       Message: Process 31232 (.xdg-desktop-po) of user 1000 dumped core.
```

```
(gdb) bt
#0  0x0000000000419aab in settings_handle_read_all ()
#1  0x00007f612d71aabd in ffi_call_unix64 () from /nix/store/s0mblhs5vmjza9dmipn74rwqflxy1fw7-libffi-3.3/lib/libffi.so.7
#2  0x00007f612d71979c in ffi_call_int () from /nix/store/s0mblhs5vmjza9dmipn74rwqflxy1fw7-libffi-3.3/lib/libffi.so.7
#3  0x00007f612dc626ec in g_cclosure_marshal_generic () from /nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgobject-2.0.so.0
#4  0x00007f612dc61ec2 in g_closure_invoke () from /nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgobject-2.0.so.0
#5  0x00007f612dc7453e in signal_emit_unlocked_R () from /nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgobject-2.0.so.0
#6  0x00007f612dc7f358 in g_signal_emitv () from /nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgobject-2.0.so.0
#7  0x000000000045b38c in _xdp_settings_skeleton_handle_method_call ()
#8  0x00007f612ddc83b0 in dispatch_in_thread_func () from /nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgio-2.0.so.0
#9  0x00007f612dd5c13e in g_task_thread_pool_thread () from /nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgio-2.0.so.0
#10 0x00007f612dba0c34 in g_thread_pool_thread_proxy () from /nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libglib-2.0.so.0
#11 0x00007f612dba03cd in g_thread_proxy () from /nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libglib-2.0.so.0
#12 0x00007f612db0aead in start_thread () from /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libpthread.so.0
#13 0x00007f612da3bd2f in clone () from /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6
```

Unfortunately, I don't know how to do the debug symbol bit as requested by @jtojnar [here](https://github.com/flatpak/xdg-desktop-portal/issues/501#issuecomment-713469287). I should probably know/learn how to do this.


**To Reproduce**

I don't know exact steps. #84233 documents the rough steps to enable pipewire+firefox scenario.

I don't know what broke this. It worked when #84233 was authored/merged and for some time after. **Note** that this problem is independent of `firefox`, and occurs when other applications trigger paths that reach out to xdg portals (presumably via dbus).

**Expected behavior**

XDG Portal not to crash, and XDG Portal GTK/WLR to handle portal requests properly.

**Metadata**
It's current `nixos-unstable-small`. 8294af02845210169290240e6fd356f6b7ea3f11

Maintainer information:
ccing people who've touched the xdg module: cc: @worldofpeace @jtojnar 

(if anyone knows `hexa-` from `freenode`'s GitHub handle, ping them, they were having this issue too I think)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101297
