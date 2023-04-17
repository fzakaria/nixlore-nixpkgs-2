From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT6 programs fail when using a custom keyboard layout
Date: Mon, 17 Apr 2023 16:32:41 +0000
Message-ID: <226484.c1511709314@nixpkgs.nixlore.dev>
In-Reply-To: <226484@nixpkgs.nixlore.dev>
References: <226484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226484#issuecomment-1511709314
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is definitely not limited to Anki, I see a similar thing with Calibre when trying to open a book:
```
$ calibre
xkbcommon: ERROR: Couldn't process include statement for 'gb(qw0rty)'
xkbcommon: ERROR: Abandoning symbols file "(unnamed)"
xkbcommon: ERROR: Failed to compile xkb_symbols
xkbcommon: ERROR: Failed to compile keymap
[1014028:1014052:0417/142531.477515:FATAL:xkb_keyboard_layout_engine.cc(652)] Keymap file failed to load: gb-qw0rty
#0 0x7f0f3ecfea19 base::debug::CollectStackTrace()
#1 0x7f0f3ec51306 base::debug::StackTrace::StackTrace()
#2 0x7f0f3ec4232b logging::LogMessage::~LogMessage()
#3 0x7f0f3f975f8e ui::(anonymous namespace)::LoadKeymap()
#4 0x7f0f3f973ff6 base::internal::Invoker<>::RunOnce()
#5 0x7f0f3ecb455a base::TaskAnnotator::RunTaskImpl()
#6 0x7f0f3ece4043 _ZN4base13TaskAnnotator7RunTaskIJZNS_8internal11TaskTracker11RunTaskImplERNS2_4TaskERKNS_10TaskTraitsEPNS2_10TaskSourceERKNS_13SequenceTokenEEUlRN8perfetto12EventContextEE_EEEvNSE_12StaticStringERNS_11PendingTaskEDpOT_.constprop.0
#7 0x7f0f3ece468b base::internal::TaskTracker::RunContinueOnShutdown()
#8 0x7f0f3ece480e base::internal::TaskTracker::RunTask()
#9 0x7f0f3ed1bcd8 base::internal::TaskTrackerPosix::RunTask()
#10 0x7f0f3ecdfca1 base::internal::TaskTracker::RunAndPopNextTask()
#11 0x7f0f3ecef39e base::internal::WorkerThread::RunWorker()
#12 0x7f0f3ecefb7d base::internal::WorkerThread::RunPooledWorker()
#13 0x7f0f3ed1beeb base::(anonymous namespace)::ThreadFunc()
#14 0x7f0f5b09fe24 start_thread
#15 0x7f0f5b1219b0 __clone3
Task trace:
#0 0x7f0f3f9751e6 ui::XkbKeyboardLayoutEngine::SetCurrentLayoutByNameWithCallback()
```
