From: "cebaa" <cebaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Sun, 21 Jun 2020 20:20:26 +0000
Message-ID: <89806.c647176738@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-647176738
X-GitHub-Login: cebaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Ma27, this seems to be mostly working. `configmgr` and `conncenter` work fine from what I see. `selfservice` starts, but runs into this issue:
```
[cebaa@ws07:/nix/store/pnf3ympk8ypfvz992hjpxvjfyzpbbsgw-citrix-workspace-20.04.0.21/opt/citrix-icaclient]$ G_DEBUG=fatal-criticals gdb ./.selfservice-wrapped
GNU gdb (GDB) 8.3.1
Copyright (C) 2019 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from ./.selfservice-wrapped...

warning: Loadable section ".dynstr" outside of ELF segments
(No debugging symbols found in ./.selfservice-wrapped)
(gdb) run
Starting program: /nix/store/pnf3ympk8ypfvz992hjpxvjfyzpbbsgw-citrix-workspace-20.04.0.21/opt/citrix-icaclient/.selfservice-wrapped 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libthread_db.so.1".
warning: File "/nix/store/7w0ixsxzv2y3d6h59cm8vck26988m61g-gcc-9.3.0-lib/lib/libstdc++.so.6.0.28-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/danv012gh0aakh8xnk2b35vahklz72mk-gcc-9.2.0-lib".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/7w0ixsxzv2y3d6h59cm8vck26988m61g-gcc-9.3.0-lib/lib/libstdc++.so.6.0.28-gdb.py
line to your configuration file "/home/cebaa/.gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/cebaa/.gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
[New Thread 0x7fffee569700 (LWP 16320)]
[Detaching after vfork from child process 16321]
[Detaching after fork from child process 16322]
[Detaching after fork from child process 16323]
[New Thread 0x7fffedae3700 (LWP 16324)]
[New Thread 0x7fffed2e2700 (LWP 16325)]
[New Thread 0x7fffeca97700 (LWP 16326)]
[New Thread 0x7fffdae7f700 (LWP 16327)]
[New Thread 0x7fffd9eff700 (LWP 16328)]
[New Thread 0x7fffd96fe700 (LWP 16329)]
[New Thread 0x7fffd8efd700 (LWP 16330)]
[New Thread 0x7fff8bffd700 (LWP 16331)]
[New Thread 0x7fff8b7fc700 (LWP 16332)]
[Detaching after fork from child process 16333]
[Detaching after fork from child process 16334]
[Detaching after fork from child process 16335]
[Detaching after fork from child process 16336]

(.selfservice-wrapped:16314): GLib-CRITICAL **: 16:11:17.634: g_variant_new_string: assertion 'g_utf8_validate (string, -1, NULL)' failed

Thread 2 ".selfservice-wr" received signal SIGTRAP, Trace/breakpoint trap.
[Switching to Thread 0x7fffee569700 (LWP 16320)]
0x00007ffff6e8b405 in _g_log_abort () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
(gdb) where
#0  0x00007ffff6e8b405 in _g_log_abort () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#1  0x00007ffff6e8c6d9 in g_logv () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#2  0x00007ffff6e8c89f in g_log () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#3  0x00007ffff6ebcfd5 in g_variant_new_string () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#4  0x00007ffff6ec0d98 in g_variant_valist_new_nnp () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#5  0x00007ffff6ec216b in g_variant_valist_new () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#6  0x00007ffff6ec20d9 in g_variant_valist_new () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#7  0x00007ffff6ec2542 in g_variant_new_va () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#8  0x00007ffff6ec2693 in g_variant_new () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#9  0x00007ffff449db25 in WebKitInjectedBundleClient::getInjectedBundleInitializationUserData(WebKit::WebProcessPool&) ()
   from /nix/store/4s2bz94rpd874wqxx3mrngdhr1rdj90q-webkitgtk-2.28.2/lib/libwebkit2gtk-4.0.so.37
#10 0x00007ffff44167b1 in WebKit::WebProcessPool::initializeNewWebProcess(WebKit::WebProcessProxy&, WebKit::WebsiteDataStore*, WebKit::WebProcessProxy::IsPrewarmed) ()
   from /nix/store/4s2bz94rpd874wqxx3mrngdhr1rdj90q-webkitgtk-2.28.2/lib/libwebkit2gtk-4.0.so.37
#11 0x00007ffff4417415 in WebKit::WebProcessPool::createNewWebProcess(WebKit::WebsiteDataStore*, WebKit::WebProcessProxy::IsPrewarmed) ()
   from /nix/store/4s2bz94rpd874wqxx3mrngdhr1rdj90q-webkitgtk-2.28.2/lib/libwebkit2gtk-4.0.so.37
#12 0x00007ffff43c67de in WebKit::WebProcessPool::processForRegistrableDomain(WebKit::WebsiteDataStore&, WebKit::WebPageProxy*, WebCore::RegistrableDomain const&) ()
   from /nix/store/4s2bz94rpd874wqxx3mrngdhr1rdj90q-webkitgtk-2.28.2/lib/libwebkit2gtk-4.0.so.37
#13 0x00007ffff43c63ec in WebKit::WebPageProxy::launchProcess(WebCore::RegistrableDomain const&, WebKit::WebPageProxy::ProcessLaunchReason) ()
   from /nix/store/4s2bz94rpd874wqxx3mrngdhr1rdj90q-webkitgtk-2.28.2/lib/libwebkit2gtk-4.0.so.37
#14 0x00007ffff43ca15c in WebKit::WebPageProxy::loadRequest(WebCore::ResourceRequest&&, WebCore::ShouldOpenExternalURLsPolicy, API::Object*) ()
   from /nix/store/4s2bz94rpd874wqxx3mrngdhr1rdj90q-webkitgtk-2.28.2/lib/libwebkit2gtk-4.0.so.37
#15 0x00007ffff44c5b1a in webkit_web_view_load_uri () from /nix/store/4s2bz94rpd874wqxx3mrngdhr1rdj90q-webkitgtk-2.28.2/lib/libwebkit2gtk-4.0.so.37
#16 0x00000000004194db in ?? ()
#17 0x00007ffff6e8532e in g_main_context_dispatch () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#18 0x00007ffff6e856e0 in g_main_context_iterate.isra () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#19 0x00007ffff6e859b3 in g_main_loop_run () from /nix/store/qajqzmvfaqwvszadx1149pabf9ivr276-glib-2.64.3/lib/libglib-2.0.so.0
#20 0x00007ffff7664d85 in gtk_main () from /nix/store/kpsdndqkxnhiyj9xayzqjg1bh0vpd3z3-gtk+3-3.24.20/lib/libgtk-3.so.0
#21 0x0000000000419246 in ?? ()
#22 0x00007ffff7e4aedd in start_thread () from /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libpthread.so.0
#23 0x00007ffff1e43acf in clone () from /nix/store/c2rlh7xa8fcgg7qz8pl76ipvvb172c6k-glibc-2.30/lib/libc.so.6
(gdb) 
```
Let me know if I can help with troubleshooting this somehow.

I've managed to connect in using `util/storebrowse`, so at least there's a workable solution - maybe worth including this into `bin` as well.
