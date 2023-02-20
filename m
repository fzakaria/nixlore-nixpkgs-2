From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Mon, 20 Feb 2023 16:20:26 +0000
Message-ID: <204005.c1437269120@nixpkgs.nixlore.dev>
In-Reply-To: <204005@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#issuecomment-1437269120
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do receive a crash when launching a new project based on the `3D (URP)` template:
```
Builtin Sky manager started.
Caught fatal signal - signo:11 code:128 errno:0 addr:(nil)
Obtained 28 stack frames.
#0  0x00558a97df3edc in burst_signal_handler(int, siginfo_t*, void*)
#1  0x007f6834791bf0 in __sigaction
#2  0x007f683bad16d9 in g_type_check_instance
#3  0x007f683bac5d74 in g_signal_handlers_disconnect_matched
#4  0x00558a9940c033 in DisconnectGtkSignal(void*, GtkCallbackResponse (*)(), void*)
#5  0x00558a98c90cfd in MenuItem::~MenuItem()
#6  0x00558a98c95673 in RemoveItemFromMenu(std::list<MenuItem, std::allocator<MenuItem> >*, core::basic_string_ref<char>)
#7  0x00558a98c956b3 in RemoveItemFromMenu(std::list<MenuItem, std::allocator<MenuItem> >*, core::basic_string_ref<char>)
#8  0x00558a98c954e3 in MenuController::RemoveMenuItem(core::basic_string_ref<char>)
#9  0x00558a978fe81c in Menu_CUSTOM_RemoveMenuItem(ScriptingBackendNativeStringPtrOpaque*)
#10 0x00000041a2f243 in (wrapper managed-to-native) UnityEditor.Menu:RemoveMenuItem (string)
#11 0x00000041a2e51f in UnityEditor.EditorApplication/<>c__DisplayClass110_0:<CallDelayed>b__0 ()
#12 0x007f6654046258 in mono_get_runtime_build_info
#13 0x007f66541e513a in mono_runtime_invoke
#14 0x007f66541e5084 in mono_runtime_invoke
#15 0x00558a98212903 in scripting_method_invoke(ScriptingMethodPtr, ScriptingObjectPtr, ScriptingArguments&, ScriptingExceptionPtr*, bool)
#16 0x00558a981f0a67 in ScriptingInvocation::Invoke(ScriptingExceptionPtr*, bool)
#17 0x00558a9831e50f in Scripting::UnityEditor::EditorApplicationProxy::Internal_InvokeTickEvents(ScriptingExceptionPtr*)
#18 0x00558a9936ba93 in Application::TickTimer()
#19 0x00558a9940b67e in MainMessageIteration(void*)
#20 0x007f6837d1a8e4 in g_main_context_dispatch
#21 0x007f6837d1ac88 in g_main_context_iterate.constprop.0
#22 0x007f6837d1af73 in g_main_loop_run
#23 0x007f6834e1e3c5 in gtk_main
#24 0x00558a9940a81c in main
#25 0x007f683477d24e in __libc_start_call_main
#26 0x007f683477d309 in __libc_start_main
#27 0x00558a97599029 in _start
```
Is something missing from the environment?
