From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QT6 programs fail when using a custom keyboard layout
Date: Sun, 16 Apr 2023 14:47:09 +0000
Message-ID: <226484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226484
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

For example: `anki` doesn't respect `XKB_CONFIG_ROOT`

### Steps To Reproduce

- Add a layout to `xserver.extraLayouts`
- Use that layout with `xserver.layout`
- Build and run `anki`
- Observe that it doesn't look in the correct `$XKB_CONFIG_ROOT` for your layout:
```
❯ echo $XKB_CONFIG_ROOT
/nix/store/33x74vs3ykb3xs1442r8yg1921fy329h-xkeyboard-config-2.33/etc/X11/xkb

~/src/nixpkgs on nixos-unstable [nix-shell]
❯ anki
Running with temporary Qt5 compatibility shims.
Run with DISABLE_QT5_COMPAT=1 to confirm compatibility with Qt6.
Preparing to run...
Qt warning: In /nix/store/4p8jsn41v70p3wblmcmkhwzwmg8s821i-qgnomeplatform-0.8.4/lib/qt-5.15.8/plugins/platformthemes/libqgnomeplatformtheme.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
Qt warning: In /nix/store/ngj9sch1rfxc6d4mdki84p9mss84sxkn-adwaita-qt-1.4.1/lib/qt-5.15.8/plugins/styles/adwaita.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
Qt info:

GL Type: desktop
Surface Type: OpenGL
Surface Profile: CompatibilityProfile
Surface Version: 4.6
QSG RHI Backend: OpenGL
Using Supported QSG Backend: yes
Using Software Dynamic GL: no
Using Multithreaded OpenGL: yes

Init Parameters:
  *  application-name Anki
  *  browser-subprocess-path /nix/store/i8ppshlwyxjqn8im23wsgbry35dryyrs-qtwebengine-6.4.3/libexec/QtWebEngineProcess
  *  create-default-gl-context
  *  disable-features ConsolidatedMovementXY,InstalledApp,BackgroundFetch,WebOTP,WebPayments,WebUSB,PictureInPicture
  *  disable-setuid-sandbox
  *  disable-speech-api
  *  enable-features NetworkServiceInProcess,TracingServiceInProcess
  *  enable-threaded-compositing
  *  in-process-gpu
  *  use-gl desktop

xkbcommon: ERROR: Couldn't find file "symbols/fc660c" in include paths
xkbcommon: ERROR: 1 include paths searched:
xkbcommon: ERROR:       /nix/store/18kg67dfchk2l7ni9i0hrpbdspbxlrzw-xkeyboard-config-2.33/share/X11/xkb
xkbcommon: ERROR: Abandoning symbols file "(unnamed)"
xkbcommon: ERROR: Failed to compile xkb_symbols
xkbcommon: ERROR: Failed to compile keymap
Starting main loop...
[282321:282350:0416/224135.195895:FATAL:xkb_keyboard_layout_engine.cc(652)] Keymap file failed to load: fc660c
#0 0x7f3a6f8fea19 base::debug::CollectStackTrace()
#1 0x7f3a6f851306 base::debug::StackTrace::StackTrace()
#2 0x7f3a6f84232b logging::LogMessage::~LogMessage()
#3 0x7f3a70575f8e ui::(anonymous namespace)::LoadKeymap()
#4 0x7f3a70573ff6 base::internal::Invoker<>::RunOnce()
#5 0x7f3a6f8b455a base::TaskAnnotator::RunTaskImpl()
#6 0x7f3a6f8e4043 _ZN4base13TaskAnnotator7RunTaskIJZNS_8internal11TaskTracker11RunTaskImplERNS2_4TaskERKNS_10TaskTraitsEPNS2_10TaskSourceERKNS_13SequenceTokenEEUlRN8perfetto12EventContextEE_EEEvNSE_12StaticStringERNS_11PendingTaskEDpOT_.constprop.0
#7 0x7f3a6f8e468b base::internal::TaskTracker::RunContinueOnShutdown()
#8 0x7f3a6f8e480e base::internal::TaskTracker::RunTask()
#9 0x7f3a6f91bcd8 base::internal::TaskTrackerPosix::RunTask()
#10 0x7f3a6f8dfca1 base::internal::TaskTracker::RunAndPopNextTask()
#11 0x7f3a6f8ef39e base::internal::WorkerThread::RunWorker()
#12 0x7f3a6f8efb7d base::internal::WorkerThread::RunPooledWorker()
#13 0x7f3a6f91beeb base::(anonymous namespace)::ThreadFunc()
#14 0x7f3a8d29fe24 start_thread
#15 0x7f3a8d3219b0 __clone3
Task trace:
#0 0x7f3a705751e6 ui::XkbKeyboardLayoutEngine::SetCurrentLayoutByNameWithCallback()

[1]    282321 trace trap (core dumped)  anki
```### Expected behavior

Anki starts (and uses the correct layout)

### Notify maintainers

@oxij @Profpatsch @euank

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.2, NixOS, 23.05 (Stoat), 23.05pre461539.c90c4025bb6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/e/src/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226484
