From: "rldp" <rldp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacefm crashes on start
Date: Fri, 05 Feb 2021 18:17:40 +0000
Message-ID: <107242.c774201577@nixpkgs.nixlore.dev>
In-Reply-To: <107242@nixpkgs.nixlore.dev>
References: <107242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107242#issuecomment-774201577
X-GitHub-Login: rldp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still crashing with the same error message.
Then out of curiosity I ran `coredumpctl debug`. The backtrace of the main thread has:

> Thread 1 (Thread 0x7fa68b6f2d40 (LWP 10401)):
#0  0x0000000000000000 in ?? ()
#1  0x00007fa6931c3ceb in g_hash_table_lookup () from /nix/store/hnk0s558k2h4v8abjzagagflvw1l0cb2-glib-2.66.4/lib/libglib-2.0.so.0
#2  0x00007fa69375c50c in gdk_x11_window_lookup_for_display () from /nix/store/8pidhwid3ww58wlq705irf48c01dr0hv-gtk+3-3.24.24/lib/libgdk-3.so.0
#3  0x0000000000499915 in get_desktop_index (win=win@entry=0x0) at main-window.c:4179
#4  0x000000000049bfd1 in fm_main_window_get_on_current_desktop () at main-window.c:4225
#5  0x0000000000496343 in handle_parsed_commandline_args () at main.c:1143
#6  0x0000000000421808 in main (argc=<optimized out>, argv=<optimized out>) at main.c:1526

and now I am wondering about `gdk_x11_window_lookup(),` as I am running Wayland and sway. I don't know if it's relevant though.
