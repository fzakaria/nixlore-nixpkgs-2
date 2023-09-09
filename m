From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remmina client to GNOME remote desktop server (RDP) results in black screen
Date: Sat, 09 Sep 2023 20:33:44 +0000
Message-ID: <238800.c1712595751@nixpkgs.nixlore.dev>
In-Reply-To: <238800@nixpkgs.nixlore.dev>
References: <238800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238800#issuecomment-1712595751
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a similar issue with the default Windows RDP client. Logs from `journalctl`:
```
Sep 09 14:47:47 server gnome-remote-desktop-daemon[12088]: [14:47:47:625] [12088:12262] [WARN][com.winpr.negotiate] - AcceptSecurityContext status SEC_I_CONTINUE_NEEDED [0x00090312]
Sep 09 14:47:47 server gnome-remote-desktop-daemon[12088]: [14:47:47:628] [12088:12262] [WARN][com.winpr.negotiate] - AcceptSecurityContext status SEC_I_COMPLETE_NEEDED [0x00090313]
Sep 09 14:47:47 server gnome-remote-desktop-daemon[12088]: [14:47:47:628] [12088:12262] [ERROR][com.freerdp.core.transport] - BIO_read returned a system error 104: Connection reset by peer
Sep 09 14:47:47 server gnome-remote-desktop-daemon[12088]: [14:47:47:628] [12088:12262] [ERROR][com.freerdp.core] - transport_read_layer:freerdp_set_last_error_ex ERRCONNECT_CONNECT_TRANSPORT_FAILED [0x0002000D]
Sep 09 14:47:47 server gnome-remote-desktop-daemon[12088]: [14:47:47:628] [12088:12262] [ERROR][com.freerdp.core.nla] - [nla_recv] error: -1
Sep 09 14:47:47 server gnome-remote-desktop-daemon[12088]: [14:47:47:628] [12088:12262] [ERROR][com.freerdp.core.transport] - client authentication failure
Sep 09 14:47:47 server gnome-remote-desktop-daemon[12088]: [14:47:47:629] [12088:12262] [ERROR][com.freerdp.core.peer] - peer_recv_callback: CONNECTION_STATE_INITIAL - rdp_server_accept_nego() fail
Sep 09 14:47:47 server gnome-remote-desktop-daemon[12088]: [14:47:47:629] [12088:12262] [ERROR][com.freerdp.core.transport] - transport_check_fds: transport->ReceiveCallback() - -1
Sep 09 14:47:47 server .gnome-remote-d[12088]: Unable to check file descriptor, closing connection
Sep 09 14:47:47 server gnome-remote-desktop-daemon[12088]: [14:47:47:629] [12088:12088] [ERROR][com.freerdp.core.transport] - BIO_should_retry returned a system error 32: Broken pipe
Sep 09 14:47:47 server gnome-remote-desktop-daemon[12088]: [14:47:47:694] [12088:12407] [WARN][com.winpr.negotiate] - AcceptSecurityContext status SEC_I_CONTINUE_NEEDED [0x00090312]
Sep 09 14:47:47 server gnome-remote-desktop-daemon[12088]: [14:47:47:697] [12088:12407] [WARN][com.winpr.negotiate] - AcceptSecurityContext status SEC_I_COMPLETE_NEEDED [0x00090313]
Sep 09 14:47:48 server .gnome-remote-d[12088]: [RDP.RDPGFX] CapsAdvertise: Accepting capability set with version RDPGFX_CAPVERSION_107, Client cap flags: H264 (AVC444): true, H264 (AVC420): true
```

I found that I could get an initial frame and *small* updates (like on-hover highlights on buttons or the desktop right-click menu) by setting colors to 15- or 16-bit, however...

Moving the mouse and hovering over things worked, but as soon as I clicked the notification tab, this *interesting* display happened and G-R-D dumped it's core `gnome-remote-desktop-daemon[29036]: double free or corruption (fasttop)`:
![image](https://github.com/NixOS/nixpkgs/assets/9124288/6adbd40f-084f-4314-ba6b-2d424612e2b7)

For interested developers (@jadahl, @pnowack ?), this was the stacktrace of the offending thread:
```
Stack trace of thread 29379:
#0  0x00007f90f2b02a8c __pthread_kill_implementation (libc.so.6 + 0x87a8c)
#1  0x00007f90f2ab3c86 raise (libc.so.6 + 0x38c86)
#2  0x00007f90f2a9d8ba abort (libc.so.6 + 0x228ba)
#3  0x00007f90f2a9e5f5 __libc_message.cold (libc.so.6 + 0x235f5)
#4  0x00007f90f2b0c735 malloc_printerr (libc.so.6 + 0x91735)
#5  0x00007f90f2b0e462 _int_free (libc.so.6 + 0x93462)
#6  0x00007f90f2b10e53 free (libc.so.6 + 0x95e53)
#7  0x00007f90f30d146a rfx_encode_message (libfreerdp2.so.2 + 0x11346a)
#8  0x0000000000436140 grd_rdp_graphics_pipeline_refresh_gfx (.gnome-remote-desktop-daemon-wrapped + 0x36140)
#9  0x0000000000443f25 take_or_encode_frame (.gnome-remote-desktop-daemon-wrapped + 0x43f25)
#10 0x0000000000444f22 grd_session_rdp_maybe_encode_new_frame (.gnome-remote-desktop-daemon-wrapped + 0x44f22)
#11 0x0000000000438e6d render_frame (.gnome-remote-desktop-daemon-wrapped + 0x38e6d)
#12 0x00007f90f3805d7f g_main_context_dispatch (libglib-2.0.so.0 + 0x5dd7f)
#13 0x00007f90f3806158 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5e158)
#14 0x00007f90f38061ec g_main_context_iteration (libglib-2.0.so.0 + 0x5e1ec)
#15 0x00000000004413a1 graphics_thread_func (.gnome-remote-desktop-daemon-wrapped + 0x413a1)
#16 0x00007f90f38327cd g_thread_proxy (libglib-2.0.so.0 + 0x8a7cd)
#17 0x00007f90f2b00dd4 start_thread (libc.so.6 + 0x85dd4)
#18 0x00007f90f2b829b0 __clone3 (libc.so.6 + 0x1079b0)
```

Other times, instead of crashing, the display just freezes and `gnome-shell` spits out some warnings:
```
.gnome-shell-wr[8839]: meta_window_set_stack_position_no_sync: assertion 'window->stack_position >= 0' failed
gnome-shell[8839]: Window manager warning: Ping serial 2771067 was reused for window W5, previous use was for window W4.
gnome-shell[8839]: Window manager warning: Ping serial 2771067 was reused for window W5, previous use was for window W4.
```
If G-R-D doesn't fully crash, I almost always have to `kill -9` it to be able to (try to) connect again.

Tangentially related (to even get something interact-able in the first place), it's important to remember that [G-R-D only supports "remote assistance" for now](https://gitlab.gnome.org/GNOME/gnome-remote-desktop/-/issues/16), which requires an active remote session already. Before logging-in, `grdctl status` shows username/password as `(empty)` instead of `(hidden)` and denies all connections.
