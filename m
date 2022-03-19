From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Sat, 19 Mar 2022 09:40:47 +0000
Message-ID: <160343.c1072977882@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1072977882
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running in VM, starting few I apps I get shell crash:
```
Mar 19 09:35:17 nixos gnome-shell[1275]: **
Mar 19 09:35:17 nixos gnome-shell[1275]: Clutter:ERROR:../clutter/clutter/clutter-actor.c:1275:clutter_actor_set_mapped: assertion failed: (!CLUTTER_ACTOR_IS_MAPPED (self))
Mar 19 09:35:17 nixos gnome-shell[1275]: Bail out! Clutter:ERROR:../clutter/clutter/clutter-actor.c:1275:clutter_actor_set_mapped: assertion failed: (!CLUTTER_ACTOR_IS_MAPPED (self))
Mar 19 09:35:17 nixos gnome-shell[1275]: == Stack trace for context 0x167e310 ==
Mar 19 09:35:17 nixos gnome-shell[1275]: #0        19a7ee8 i   resource:///org/gnome/shell/ui/windowPreview.js:369 (278f34e071f0 @ 12)
Mar 19 09:35:17 nixos gnome-shell[1275]: #1        19a7e60 i   resource:///org/gnome/shell/ui/environment.js:134 (1a51bb4cc4c0 @ 98)
Mar 19 09:35:17 nixos gnome-shell[1275]: #2        19a7dd8 i   resource:///org/gnome/shell/ui/environment.js:221 (1a51bb4cc830 @ 14)
Mar 19 09:35:17 nixos systemd[1]: Created slice Slice /system/systemd-coredump.
```
```
#0  __GI_raise (sig=sig@entry=6) at ../sysdeps/unix/sysv/linux/raise.c:49
#1  0x0000000000404192 in dump_gjs_stack_on_signal_handler (signo=6) at ../src/main.c:353
#2  <signal handler called>
#3  __GI_raise (sig=sig@entry=6) at ../sysdeps/unix/sysv/linux/raise.c:49
#4  0x00007f8150fb3533 in __GI_abort () at abort.c:79
#5  0x00007f8151e94dcc in g_assertion_message (domain=<optimized out>, file=0x7f81514bf7b8 "../clutter/clutter/clutter-actor.c", line=<optimized out>, func=<optimized out>, message=<optimized out>)
    at ../glib/gtestutils.c:3253
#6  0x00007f8151ef447b in g_assertion_message_expr (domain=domain@entry=0x7f81514bd5d5 "Clutter", file=file@entry=0x7f81514bf7b8 "../clutter/clutter/clutter-actor.c", line=line@entry=1275, 
    func=func@entry=0x7f81514c3af0 <__func__.234> "clutter_actor_set_mapped", expr=expr@entry=0x7f81514bf7e0 "!CLUTTER_ACTOR_IS_MAPPED (self)") at ../glib/gtestutils.c:3279
#7  0x00007f8151433c5a in clutter_actor_set_mapped (self=self@entry=0x4c091e0, mapped=mapped@entry=0) at ../clutter/clutter/clutter-actor.c:1275
#8  0x00007f81514382ea in clutter_actor_update_map_state (self=0x4c091e0, change=<optimized out>) at ../clutter/clutter/clutter-actor.c:1445
#9  0x00007f8151fc6849 in _g_closure_invoke_va (closure=closure@entry=0x14abba0, return_value=return_value@entry=0x0, instance=instance@entry=0x4c091e0, args=args@entry=0x7ffe2e9b4240, n_params=0, 
    param_types=0x0) at ../gobject/gclosure.c:893
#10 0x00007f8151fdef1b in g_signal_emit_valist (instance=0x4c091e0, signal_id=85, detail=0, var_args=var_args@entry=0x7ffe2e9b4240) at ../gobject/gsignal.c:3406
#11 0x00007f8151fdf1af in g_signal_emit (instance=instance@entry=0x4c091e0, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3553
#12 0x00007f8151445c06 in clutter_actor_hide (self=0x4c091e0) at ../clutter/clutter/clutter-actor.c:1943
#13 0x00007f81505db86a in ffi_call_unix64 () from /nix/store/20ix3np9v02ph8fwb2v41r5mzlfg8f73-libffi-3.4.2/lib/libffi.so.8
#14 0x00007f81505da9c2 in ffi_call_int () from /nix/store/20ix3np9v02ph8fwb2v41r5mzlfg8f73-libffi-3.4.2/lib/libffi.so.8
#15 0x00007f815155f807 in Gjs::Function::invoke(JSContext*, JS::CallArgs const&, JS::Handle<JSObject*>, _GIArgument*) [clone .localalias] ()
   from /nix/store/xnljh68grjcb7ns3l8x4qdvf4mgjnydw-gjs-1.71.90/lib/libgjs.so.0
#16 0x00007f815155fe87 in Gjs::Function::call(JSContext*, unsigned int, JS::Value*) () from /nix/store/xnljh68grjcb7ns3l8x4qdvf4mgjnydw-gjs-1.71.90/lib/libgjs.so.0
#17 0x00007f814f2c5280 in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct, js::CallReason) ()
   from /nix/store/vww09izmiginyrfdbzspkz6saalxasa6-spidermonkey-91.7.0/lib/libmozjs-91.so
#18 0x00007f814f2b7f09 in Interpret(JSContext*, js::RunState&) () from /nix/store/vww09izmiginyrfdbzspkz6saalxasa6-spidermonkey-91.7.0/lib/libmozjs-91.so
#19 0x00007f814f2c4a1b in js::RunScript(JSContext*, js::RunState&) () from /nix/store/vww09izmiginyrfdbzspkz6saalxasa6-spidermonkey-91.7.0/lib/libmozjs-91.so
#20 0x00007f814f2c4df9 in js::InternalCallOrConstruct(JSContext*, JS::CallArgs const&, js::MaybeConstruct, js::CallReason) ()
   from /nix/store/vww09izmiginyrfdbzspkz6saalxasa6-spidermonkey-91.7.0/lib/libmozjs-91.so
#21 0x00007f814f2c6513 in js::Call(JSContext*, JS::Handle<JS::Value>, JS::Handle<JS::Value>, js::AnyInvokeArgs const&, JS::MutableHandle<JS::Value>, js::CallReason) ()
   from /nix/store/vww09izmiginyrfdbzspkz6saalxasa6-spidermonkey-91.7.0/lib/libmozjs-91.so
#22 0x00007f814f355472 in JS_CallFunction(JSContext*, JS::Handle<JSObject*>, JS::Handle<JSFunction*>, JS::HandleValueArray const&, JS::MutableHandle<JS::Value>) ()
   from /nix/store/vww09izmiginyrfdbzspkz6saalxasa6-spidermonkey-91.7.0/lib/libmozjs-91.so
#23 0x00007f815155936c in Gjs::Closure::invoke(JS::Handle<JSObject*>, JS::HandleValueArray const&, JS::MutableHandle<JS::Value>) () from /nix/store/xnljh68grjcb7ns3l8x4qdvf4mgjnydw-gjs-1.71.90/lib/libgjs.so.0
#24 0x00007f8151589b11 in Gjs::Closure::marshal(_GValue*, unsigned int, _GValue const*, void*, void*) () from /nix/store/xnljh68grjcb7ns3l8x4qdvf4mgjnydw-gjs-1.71.90/lib/libgjs.so.0
#25 0x00007f8151fc661f in g_closure_invoke (closure=0x2d72730, return_value=return_value@entry=0x0, n_param_values=2, param_values=param_values@entry=0x7ffe2e9b5340, 
    invocation_hint=invocation_hint@entry=0x7ffe2e9b52c0) at ../gobject/gclosure.c:830
#26 0x00007f8151fd856b in signal_emit_unlocked_R (node=node@entry=0x2ec1970, detail=detail@entry=0, instance=instance@entry=0x2013330, emission_return=emission_return@entry=0x0, 
    instance_and_params=instance_and_params@entry=0x7ffe2e9b5340) at ../gobject/gsignal.c:3743
#27 0x00007f8151fdec4f in g_signal_emit_valist (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>, var_args=var_args@entry=0x7ffe2e9b54e0) at ../gobject/gsignal.c:3496
#28 0x00007f8151fdf1af in g_signal_emit (instance=instance@entry=0x2013330, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3553
#29 0x00007f81514aa6d3 in clutter_timeline_do_frame (timeline=0x2013330) at ../clutter/clutter/clutter-timeline.c:1303
#30 0x00007f8151466fdb in advance_timelines (frame_clock=0x1684030, frame_clock=0x1684030, time_us=280084020) at ../clutter/clutter/clutter-frame-clock.c:201
#31 clutter_frame_clock_dispatch (time_us=280084020, frame_clock=0x1684030) at ../clutter/clutter/clutter-frame-clock.c:697
#32 frame_clock_source_dispatch (source=<optimized out>, callback=<optimized out>, user_data=<optimized out>) at ../clutter/clutter/clutter-frame-clock.c:751
#33 0x00007f8151ecadeb in g_main_dispatch (context=0x12225a0) at ../glib/gmain.c:3417
#34 g_main_context_dispatch (context=0x12225a0) at ../glib/gmain.c:4135
#35 0x00007f8151ecb098 in g_main_context_iterate (context=0x12225a0, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4211
#36 0x00007f8151ecb383 in g_main_loop_run (loop=0x1e22690) at ../glib/gmain.c:4411
#37 0x00007f8151248234 in meta_context_run_main_loop (context=context@entry=0x121c0c0, error=error@entry=0x7ffe2e9b5850) at ../src/core/meta-context.c:437
#38 0x0000000000403923 in main (argc=<optimized out>, argv=<optimized out>) at ../src/main.c:566
```
