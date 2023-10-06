From: "n-riesco" <n-riesco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki: NixOS 23.05: Received signal 11 SEGV_ACCERR 7fe40a36a75a
Date: Fri, 06 Oct 2023 13:28:01 +0000
Message-ID: <259379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259379
X-GitHub-Login: n-riesco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Anki terminated by SIGSEV signal while adding a card.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch `anki` in a desktop environment using Wayland (see https://github.com/NixOS/nixpkgs/issues/259379#issuecomment-1751819192 )
1. Open a deck
2. Click on `Add` to add a card
3. Type some text either on the front or the back text box
4. Select some text
5. Press `ctrl+c` to copy the selection to the clipboard
6. After a few seconds, `anki` is terminated by a SIGSEV signal

### Expected behavior
Anki isn't terminated

### Screenshots
N/A

### Additional context
Console output:
```console
$ anki
Running with temporary Qt5 compatibility shims.
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
Qt warning: QGuiApplication::setDesktopFileName: the specified desktop file name ends with .desktop. For compatibility reasons, the .desktop suffix will be removed. Please specify a desktop file name without .desktop suffix 
Starting main loop...
JS warning /_anki/js/note_creator.js:4 No version information available for component [tex]/noerrors
JS warning /_anki/js/note_creator.js:4 No version information available for component [tex]/mathtools
JS warning /_anki/js/note_creator.js:4 No version information available for component [tex]/mhchem
JS warning /_anki/js/note_creator.js:4 No version information available for component [tex]/noerrors
JS warning /_anki/js/note_creator.js:4 No version information available for component [tex]/mathtools
JS warning /_anki/js/note_creator.js:4 No version information available for component [tex]/mhchem
JS warning /_anki/js/note_creator.js:4 No version information available for component [tex]/noerrors
JS warning /_anki/js/note_creator.js:4 No version information available for component [tex]/mathtools
JS warning /_anki/js/note_creator.js:4 No version information available for component [tex]/mhchem
Received signal 11 SEGV_ACCERR 7fe40a36a75a
#0 0x7fe46c1e48a5 base::debug::CollectStackTrace()
#1 0x7fe46c123666 base::debug::StackTrace::StackTrace()
#2 0x7fe46c1e4cd3 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7fe47cf72d60 (/nix/store/46m4xx889wlhsdj72j38fnlyyvvvvbyb-glibc-2.37-8/lib/libc.so.6+0x38d5f)
#4 0x7fe474fed4c2 QInternalMimeData::formatsHelper()
#5 0x7fe46131c2ac QtWaylandClient::QWaylandDataSource::QWaylandDataSource()
#6 0x7fe46131628d QtWaylandClient::QWaylandClipboard::setMimeData()
#7 0x7fe4759ecffb meth_QClipboard_setMimeData
#8 0x7fe47d465103 cfunction_call
#9 0x7fe47d31f930 _PyObject_MakeTpCall.localalias
#10 0x7fe47d25ec29 call_function
#11 0x7fe47d26539b _PyEval_EvalFrameDefault
#12 0x7fe47d3a7206 _PyEval_Vector
#13 0x7fe47d25ec78 call_function
#14 0x7fe47d263221 _PyEval_EvalFrameDefault
#15 0x7fe47d3a7206 _PyEval_Vector
#16 0x7fe47901f9d0 PyQtSlot::call()
#17 0x7fe47901fe60 PyQtSlot::invoke()
#18 0x7fe4790200f0 PyQtSlotProxy::unislot()
#19 0x7fe47902154f PyQtSlotProxy::qt_metacall()
#20 0x7fe4789ac118 doActivate<>()
#21 0x7fe4789bc8aa QTimer::timeout()
#22 0x7fe478f1892b sipQTimer::timerEvent()
#23 0x7fe47899c8ad QObject::event()
#24 0x7fe478f187db sipQTimer::event()
#25 0x7fe473d90dd1 QApplicationPrivate::notify_helper()
#26 0x7fe47397ec7e sipQApplication::notify()
#27 0x7fe47894bc08 QCoreApplication::notifyInternal2()
#28 0x7fe478ac0389 QTimerInfoList::activateTimers()
#29 0x7fe478bd66b4 timerSourceDispatch()
#30 0x7fe478316dbd g_main_context_dispatch
#31 0x7fe478317068 g_main_context_iterate.constprop.0
#32 0x7fe4783170fc g_main_context_iteration
#33 0x7fe478bd6a7c QEventDispatcherGlib::processEvents()
#34 0x7fe478957ef3 QEventLoop::exec()
#35 0x7fe4789541d8 QCoreApplication::exec()
#36 0x7fe47397dadb meth_QApplication_exec
#37 0x7fe47d4650e7 cfunction_call
#38 0x7fe47d31f930 _PyObject_MakeTpCall.localalias
#39 0x7fe47d25ec29 call_function
#40 0x7fe47d26539b _PyEval_EvalFrameDefault
#41 0x7fe47d3a7206 _PyEval_Vector
#42 0x7fe47d25ec78 call_function
#43 0x7fe47d263221 _PyEval_EvalFrameDefault
#44 0x7fe47d3a7206 _PyEval_Vector
#45 0x7fe47d25ec78 call_function
#46 0x7fe47d263221 _PyEval_EvalFrameDefault
#47 0x7fe47d3a7206 _PyEval_Vector
#48 0x7fe47d3aef8f PyEval_EvalCode.localalias
#49 0x7fe47d4a6040 run_mod
#50 0x7fe47d4ae906 _PyRun_SimpleFileObject.localalias
#51 0x7fe47d4af121 _PyRun_AnyFileObject.localalias
#52 0x7fe47d4b426a Py_RunMain.localalias
#53 0x7fe47cf5dace __libc_start_call_main
#54 0x7fe47cf5db89 __libc_start_main_alias_2
#55 0x000000401075 _start
  r8: 0000000000000007  r9: 00000000035dc9d0 r10: d009fc6540cd1c27 r11: 00007fe47d111aa0
 r12: 00007fe3f41128b0 r13: 000000000152ee00 r14: 0000000000000000 r15: 00007fe46134db10
  di: 00007ffffbcd9d70  si: 00007fe3f41128b0  bp: 00000000035dc5d0  bx: 00007ffffbcd9d70
  dx: 00007fe461349fa0  ax: 00007fe40a36a6f2  cx: 00000000000000e1  sp: 00007ffffbcd9ce0
  ip: 00007fe474fed4c2 efl: 0000000000010202 cgf: 002b000000000033 erf: 0000000000000004
 trp: 000000000000000e msk: 0000000000000000 cr2: 00007fe40a36a75a
[end of stack trace]
fish: Job 1, 'anki' terminated by signal SIGSEGV (Address boundary error)
```
### Notify maintainers

@oxij
@euank

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.4076.8a4c17493e5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259379
