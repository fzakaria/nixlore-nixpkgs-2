From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-network-displays: init at 0.90.4
Date: Sun, 20 Sep 2020 11:27:03 +0000
Message-ID: <96951.c695776109@nixpkgs.nixlore.dev>
In-Reply-To: <96951@nixpkgs.nixlore.dev>
References: <96951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96951#issuecomment-695776109
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried it and it appears to be working except for a crash. However the crash doesn't seem to be due to the packaging, probably just a bug in the program itself.

<pre>Program terminated with signal SIGSEGV, Segmentation fault.
#0  <font color="#6FAEFF">0x00007f5bd7c9d040</font> in <font color="#C4A000">g_str_hash</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libglib-2.0.so.0</font>
[Current thread is 1 (Thread 0x7f5bd5072500 (LWP 2581))]
(gdb) bt
#0  <font color="#6FAEFF">0x00007f5bd7c9d040</font> in <font color="#C4A000">g_str_hash</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libglib-2.0.so.0</font>
#1  <font color="#6FAEFF">0x00007f5bd7c9c1c8</font> in <font color="#C4A000">g_hash_table_lookup</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libglib-2.0.so.0</font>
#2  <font color="#6FAEFF">0x000000000040dbc0</font> in <font color="#C4A000">provider_sink_removed_cb</font> ()
#3  <font color="#6FAEFF">0x00007f5bd7d98ec2</font> in <font color="#C4A000">g_closure_invoke</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgobject-2.0.so.0</font>
#4  <font color="#6FAEFF">0x00007f5bd7dabdc4</font> in <font color="#C4A000">signal_emit_unlocked_R</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgobject-2.0.so.0</font>
#5  <font color="#6FAEFF">0x00007f5bd7db6fef</font> in <font color="#C4A000">g_signal_emit_valist</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgobject-2.0.so.0</font>
#6  <font color="#6FAEFF">0x00007f5bd7db82b5</font> in <font color="#C4A000">g_signal_emit_by_name</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgobject-2.0.so.0</font>
#7  <font color="#6FAEFF">0x0000000000410181</font> in <font color="#C4A000">peer_removed_cb</font> ()
#8  <font color="#6FAEFF">0x00007f5bd7d98ec2</font> in <font color="#C4A000">g_closure_invoke</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgobject-2.0.so.0</font>
#9  <font color="#6FAEFF">0x00007f5bd7dabdc4</font> in <font color="#C4A000">signal_emit_unlocked_R</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgobject-2.0.so.0</font>
#10 <font color="#6FAEFF">0x00007f5bd7db6fef</font> in <font color="#C4A000">g_signal_emit_valist</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgobject-2.0.so.0</font>
#11 <font color="#6FAEFF">0x00007f5bd7db797f</font> in <font color="#C4A000">g_signal_emit</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgobject-2.0.so.0</font>
#12 <font color="#6FAEFF">0x00007f5bd735c64c</font> in <font color="#C4A000">_nm_client_notify_event_queue_emit_obj_signal_cb</font> () from <font color="#98FF36">/nix/store/r39bj3cs352gbp5m0awjldk7pgjlz7gd-network-manager-1.26.0/lib/libnm.so.0</font>
#13 <font color="#6FAEFF">0x00007f5bd735bb4c</font> in <font color="#C4A000">_nm_client_notify_event_emit_parts</font> () from <font color="#98FF36">/nix/store/r39bj3cs352gbp5m0awjldk7pgjlz7gd-network-manager-1.26.0/lib/libnm.so.0</font>
#14 <font color="#6FAEFF">0x00007f5bd73680cd</font> in <font color="#C4A000">_dbus_handle_changes_commit</font> () from <font color="#98FF36">/nix/store/r39bj3cs352gbp5m0awjldk7pgjlz7gd-network-manager-1.26.0/lib/libnm.so.0</font>
#15 <font color="#6FAEFF">0x00007f5bd736b86c</font> in <font color="#C4A000">_dbus_properties_changed_cb</font> () from <font color="#98FF36">/nix/store/r39bj3cs352gbp5m0awjldk7pgjlz7gd-network-manager-1.26.0/lib/libnm.so.0</font>
#16 <font color="#6FAEFF">0x00007f5bd7ee02eb</font> in <font color="#C4A000">emit_signal_instance_in_idle_cb</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgio-2.0.so.0</font>
#17 <font color="#6FAEFF">0x00007f5bd7cae31e</font> in <font color="#C4A000">g_main_context_dispatch</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libglib-2.0.so.0</font>
#18 <font color="#6FAEFF">0x00007f5bd7cae6d0</font> in <font color="#C4A000">g_main_context_iterate.isra</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libglib-2.0.so.0</font>
#19 <font color="#6FAEFF">0x00007f5bd7cae75f</font> in <font color="#C4A000">g_main_context_iteration</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libglib-2.0.so.0</font>
#20 <font color="#6FAEFF">0x00007f5bd7ebba1d</font> in <font color="#C4A000">g_application_run</font> () from <font color="#98FF36">/nix/store/vlsc0gm44gdvw7l69yk4z3xbwfvk3v13-glib-2.64.5/lib/libgio-2.0.so.0</font>
#21 <font color="#6FAEFF">0x0000000000409816</font> in <font color="#C4A000">main</font> ()
</pre>
