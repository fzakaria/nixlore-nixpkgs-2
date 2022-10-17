From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use upstream make install
Date: Mon, 17 Oct 2022 12:01:01 +0000
Message-ID: <195744.c1280746546@nixpkgs.nixlore.dev>
In-Reply-To: <195744@nixpkgs.nixlore.dev>
References: <195744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195744#issuecomment-1280746546
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely unrelated to this change (I've never tried the Qt 6 branch before) but It seems there is an issue with xkbcommon, in particular is not respecting $XKB_CONFIG_ROOT and qutebrowser hard crashes if you have set a layout with the `xserver.extraLayouts` option.
```
xkbcommon: ERROR: Couldn't find file "symbols/rn" in include paths
xkbcommon: ERROR: 1 include paths searched:
xkbcommon: ERROR: 	/nix/store/z3b6rf9qddnj4wspddv5v2msbynkxzmn-xkeyboard-config-2.33/share/X11/xkb
xkbcommon: ERROR: Abandoning symbols file "(unnamed)"
xkbcommon: ERROR: Failed to compile xkb_symbols
xkbcommon: ERROR: Failed to compile keymap
[471101:471128:1017/140223.715803:FATAL:xkb_keyboard_layout_engine.cc(652)] Keymap file failed to load: rn
#0 0x7f24b2d9fad9 base::debug::CollectStackTrace()
#1 0x7f24b2cf1526 base::debug::StackTrace::StackTrace()
#2 0x7f24b2ce38ab logging::LogMessage::~LogMessage()
#3 0x7f24b3a68a05 ui::(anonymous namespace)::LoadKeymap()
#4 0x7f24b3a66b2f base::internal::Invoker<>::RunOnce()
#5 0x7f24b2d530c3 base::TaskAnnotator::RunTaskImpl()
#6 0x7f24b2d83de3 _ZN4base13TaskAnnotator7RunTaskIJZNS_8internal11TaskTracker11RunTaskImplERNS2_4TaskERKNS_10TaskTraitsEPNS2_10TaskSourceERKNS_13SequenceTokenEEUlRN8perfetto12EventContextEE_EEEvNSE_12StaticStringERNS_11PendingTaskEDpOT_.constprop.0
#7 0x7f24b2d844eb base::internal::TaskTracker::RunContinueOnShutdown()
#8 0x7f24b2d84670 base::internal::TaskTracker::RunTask()
#9 0x7f24b2dbb4be base::internal::TaskTrackerPosix::RunTask()
#10 0x7f24b2d7fa7d base::internal::TaskTracker::RunAndPopNextTask()
#11 0x7f24b2d8f414 base::internal::WorkerThread::RunWorker()
#12 0x7f24b2d8fbfd base::internal::WorkerThread::RunPooledWorker()
#13 0x7f24b2dbb6db base::(anonymous namespace)::ThreadFunc()
#14 0x7f24cde88e86 start_thread
#15 0x7f24cdf0fc60 __clone3
Task trace:
#0 0x7f24b3a67ce3 ui::XkbKeyboardLayoutEngine::SetCurrentLayoutByNameWithCallback()

fish: Job 1, 'result/bin/qutebrowser -T' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
