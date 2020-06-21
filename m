From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Sun, 21 Jun 2020 09:52:47 +0000
Message-ID: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to use the pipewire support in Chromium to do screensharing on Wayland. I have gotten this working on other distros. However on nix, xdg-desktop-portal segfaults. Here is a backtrace:
```
#0  append_parent_permissions (remote=remote@entry=0x7fe72000fbb0, permission_items=permission_items@entry=0x7fe714006ef0, 
    string_stash=string_stash@entry=0x7fe728aa6688, global=0x0, permission=permission@entry=0x484c07 "r--") at src/screen-cast.c:530
530	 if (global->parent_id == 0)
[Current thread is 1 (Thread 0x7fe728aa7700 (LWP 2540))]
warning: File "/nix/store/7w0ixsxzv2y3d6h59cm8vck26988m61g-gcc-9.3.0-lib/lib/libstdc++.so.6.0.28-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/danv012gh0aakh8xnk2b35vahklz72mk-gcc-9.2.0-lib:/nix/store/a6z7ighixg7gb6krf9k60ylgmahij63x-gcc-9.3.0-lib/lib/libstdc++.so.6.0.28-gdb.py".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/7w0ixsxzv2y3d6h59cm8vck26988m61g-gcc-9.3.0-lib/lib/libstdc++.so.6.0.28-gdb.py
line to your configuration file "/home/james/.gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/james/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
(gdb) bt
#0  append_parent_permissions (remote=remote@entry=0x7fe72000fbb0, permission_items=permission_items@entry=0x7fe714006ef0, 
    string_stash=string_stash@entry=0x7fe728aa6688, global=0x0, permission=permission@entry=0x484c07 "r--") at src/screen-cast.c:530
#1  0x00000000004231ab in append_stream_permissions (remote=remote@entry=0x7fe72000fbb0, permission_items=permission_items@entry=0x7fe714006ef0, 
    string_stash=string_stash@entry=0x7fe728aa6688, streams=streams@entry=0x20e2020) at src/screen-cast.c:571
#2  0x00000000004233ac in open_pipewire_screen_cast_remote (app_id=<optimized out>, streams=streams@entry=0x20e2020, error=error@entry=0x7fe728aa6730)
    at src/screen-cast.c:639
#3  0x00000000004234b5 in handle_open_pipewire_remote (object=0x20d5640, invocation=0x7fe71c0145f0, in_fd_list=<optimized out>, 
    arg_session_handle=<optimized out>, arg_options=<optimized out>) at src/screen-cast.c:935
#4  0x00007fe739a55abd in ffi_call_unix64 () from /nix/store/0nnvvz3n21ripg3p2n88528scw1hgq26-libffi-3.3/lib/../lib64/libffi.so.7
#5  0x00007fe739a5479c in ffi_call_int () from /nix/store/0nnvvz3n21ripg3p2n88528scw1hgq26-libffi-3.3/lib/../lib64/libffi.so.7
#6  0x00007fe739f9c6ec in g_cclosure_marshal_generic () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libgobject-2.0.so.0
#7  0x00007fe739f9bdd4 in g_closure_invoke () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libgobject-2.0.so.0
#8  0x00007fe739fae53e in signal_emit_unlocked_R () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libgobject-2.0.so.0
#9  0x00007fe739fb9358 in g_signal_emitv () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libgobject-2.0.so.0
#10 0x0000000000453360 in _xdp_screen_cast_skeleton_handle_method_call (connection=<optimized out>, sender=<optimized out>, object_path=<optimized out>, 
    interface_name=0x7fe71c017d20 "org.freedesktop.portal.ScreenCast", method_name=0x7fe71c00bd30 "OpenPipeWireRemote", parameters=<optimized out>, 
    invocation=0x7fe71c0145f0, user_data=0x20d5640) at src/xdp-dbus.c:34229
#11 0x00007fe73a1003d0 in dispatch_in_thread_func () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libgio-2.0.so.0
#12 0x00007fe73a09413e in g_task_thread_pool_thread () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libgio-2.0.so.0
#13 0x00007fe739ed8c44 in g_thread_pool_thread_proxy () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#14 0x00007fe739ed83dd in g_thread_proxy () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#15 0x00007fe739e42edd in start_thread () from /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libpthread.so.0
#16 0x00007fe739d73acf in clone () from /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libc.so.6
```
**To Reproduce**
Steps to reproduce the behavior:
1. Enable xdg-desktop-portal-wlr and xdg-desktop-portal.
2. Go to `chrome://flags` and enable the pipewire RTC support (only available in unstable currently).
3. Go to https://mozilla.github.io/webrtc-landing/gum_test.html and try to screenshare.

As I'm on 20.03, I have this module to enable xdg-desktop-portal with debug symbols:
```nix
{ config, lib, pkgs, ... }:
with lib;
let xdp = pkgs.enableDebugging pkgs.unstable.xdg-desktop-portal;
in {
  config = {
    systemd.packages = with pkgs; [
      unstable.pipewire
      xdp 
      unstable.xdg-desktop-portal-wlr
    ];
    systemd.user.sockets.pipewire.wantedBy = [ "sockets.target" ];
    services.dbus.packages = with pkgs; [
      xdp
      unstable.xdg-desktop-portal-wlr
    ];
    environment.variables = {
      XDG_DESKTOP_PORTAL_DIR = pkgs.symlinkJoin {
        name = "xdg-portals";
        paths = [ pkgs.unstable.xdg-desktop-portal-wlr ];
      } + "/share/xdg-desktop-portal/portals";
    };
  };
}
```
If on unstable you can just use the `xdg.portal` module.

**Expected behavior**
Screen sharing should work.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@jtojnar

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.18, NixOS, 20.03.2262.2b417708c28 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2262.2b417708c28, nixos-unstable-20.09pre230335.9480bae3370"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91218
