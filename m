From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome.mutter42:_42.7_=E2=86=92_42.9?=
Date: Wed, 22 Mar 2023 12:40:28 +0000
Message-ID: <222374.c1479502648@nixpkgs.nixlore.dev>
In-Reply-To: <222374@nixpkgs.nixlore.dev>
References: <222374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222374#issuecomment-1479502648
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[GNOME 44 PR] Crash when dragging window to another workspace in multitasking view :sweat_drops:
```
#0  clutter_actor_run_actions (self=0x143c960, phase=CLUTTER_PHASE_BUBBLE, event=0x2e26390) at ../clutter/clutter/clutter-actor.c:12318
#1  clutter_actor_event (actor=actor@entry=0x143c960, event=event@entry=0x2e26390, capture=capture@entry=0) at ../clutter/clutter/clutter-actor.c:12365
#2  0x00007f4fb6b3fc06 in _clutter_actor_handle_event (self=self@entry=0x97b5c0, root=0x143c960, event=event@entry=0x2e26390) at ../clutter/clutter/clutter-actor.c:19172
#3  0x00007f4fb6b73f69 in emit_event_chain (event=0x2e26390, target=0x97b5c0) at ../clutter/clutter/clutter-main.c:681
#4  emit_event (event=<optimized out>, target=<optimized out>) at ../clutter/clutter/clutter-main.c:699
#5  _clutter_process_event_details (context=0x7b2500, event=0x2e26390, stage=0x9a81b0) at ../clutter/clutter/clutter-main.c:899
#6  _clutter_process_event (event=event@entry=0x2e26390) at ../clutter/clutter/clutter-main.c:989
#7  0x00007f4fb6b8e910 in _clutter_stage_queue_event (stage=0x9a81b0, event=0x2e26390, copy_event=1) at ../clutter/clutter/clutter-stage.c:623
#8  0x00007f4fb6b73d8e in clutter_do_event (event=<optimized out>) at ../clutter/clutter/clutter-main.c:829
#9  0x00007f4fb6ca0ac8 in meta_x11_handle_event (backend=backend@entry=0x693760, xevent=xevent@entry=0x7fff75a301a0) at ../src/backends/x11/meta-event-x11.c:106
#10 0x00007f4fb6c9f015 in handle_host_xevent (event=0x7fff75a301a0, backend=0x693760) at ../src/backends/x11/meta-backend-x11.c:405
#11 x_event_source_dispatch (source=<optimized out>, callback=<optimized out>, user_data=<optimized out>) at ../src/backends/x11/meta-backend-x11.c:458
#12 0x00007f4fb7cc4dad in g_main_dispatch (context=0x692040) at ../glib/gmain.c:3460
#13 g_main_context_dispatch (context=context@entry=0x692040) at ../glib/gmain.c:4200
#14 0x00007f4fb7cc5058 in g_main_context_iterate (context=0x692040, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4276
#15 0x00007f4fb7cc530f in g_main_loop_run (loop=0x14ea7d0) at ../glib/gmain.c:4479
#16 0x00007f4fb6cde875 in meta_context_run_main_loop (context=<optimized out>, error=error@entry=0x7fff75a303e8) at ../src/core/meta-context.c:437
#17 0x000000000042d7f4 in gala_main (args=<optimized out>, args_length1=<optimized out>) at ../src/Main.vala:85
#18 0x00007f4fb662924e in __libc_start_call_main (main=main@entry=0x4219f0 <main>, argc=argc@entry=1, argv=argv@entry=0x7fff75a30828) at ../sysdeps/nptl/libc_start_call_main.h:58
#19 0x00007f4fb6629309 in __libc_start_main_impl (main=0x4219f0 <main>, argc=1, argv=0x7fff75a30828, init=<optimized out>, fini=<optimized out>, rtld_fini=<optimized out>, 
    stack_end=0x7fff75a30818) at ../csu/libc-start.c:389
#20 0x0000000000421a25 in _start ()
```
