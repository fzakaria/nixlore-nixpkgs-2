From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtwebengine fails to compile on master
Date: Fri, 18 Mar 2022 16:44:09 +0000
Message-ID: <164738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164738
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
qtwebengine fails to compile on master, see the last few lines of the log:
```
^M[21229/24851] CXX obj/components/download/internal/common/internal/download_worker.o^M[21230/24851] CXX obj/components/download/internal/common/internal/download_job_impl.o^M[21230/24851] CXX obj/components/download/internal/common/internal/>
In file included from ../../3rdparty/chromium/extensions/browser/api/declarative_webrequest/webrequest_rules_registry.h:20,
                 from ../../3rdparty/chromium/extensions/browser/api/declarative_webrequest/webrequest_rules_registry.cc:5:
../../3rdparty/chromium/extensions/browser/api/declarative/declarative_rule.h: In instantiation of 'static std::unique_ptr<extensions::DeclarativeRule<ConditionT, ActionT> > extensions::DeclarativeRule<ConditionT, ActionT>::Create(url_matcher:>
../../3rdparty/chromium/extensions/browser/api/declarative_webrequest/webrequest_rules_registry.cc:164:71:   required from here
../../3rdparty/chromium/extensions/browser/api/declarative/declarative_rule.h:457:34: warning: moving a local object in a return statement prevents copy elision [-Wpessimizing-move]
  457 |     return std::move(error_result);
      |                                  ^
../../3rdparty/chromium/extensions/browser/api/declarative/declarative_rule.h:457:34: note: remove 'std::move' call
../../3rdparty/chromium/extensions/browser/api/declarative/declarative_rule.h:468:34: warning: moving a local object in a return statement prevents copy elision [-Wpessimizing-move]
  468 |     return std::move(error_result);
      |                                  ^
../../3rdparty/chromium/extensions/browser/api/declarative/declarative_rule.h:468:34: note: remove 'std::move' call
../../3rdparty/chromium/extensions/browser/api/declarative/declarative_rule.h:471:34: warning: moving a local object in a return statement prevents copy elision [-Wpessimizing-move]
  471 |     return std::move(error_result);
      |                                  ^
../../3rdparty/chromium/extensions/browser/api/declarative/declarative_rule.h:471:34: note: remove 'std::move' call
../../3rdparty/chromium/extensions/browser/api/declarative/declarative_rule.h:477:34: warning: moving a local object in a return statement prevents copy elision [-Wpessimizing-move]
  477 |     return std::move(error_result);
      |                                  ^
../../3rdparty/chromium/extensions/browser/api/declarative/declarative_rule.h:477:34: note: remove 'std::move' call
^M[21353/24851] CXX obj/extensions/browser/api/file_system/file_system/file_system_api.o^M[21354/24851] CXX obj/extensions/browser/api/idle/idle/idle_api.o^M[21354/24851] STAMP obj/extensions/browser/api/management/management.inputdeps.stamp^M>
../../3rdparty/chromium/components/printing/renderer/print_render_frame_helper.cc:114:6: warning: 'void printing::{anonymous}::ExecuteScript(blink::WebLocalFrame*, const char*, const base::Value&)' defined but not used [-Wunused-function]
  114 | void ExecuteScript(blink::WebLocalFrame* frame,
      |      ^~~~~~~~~~~~~
^M[21510/24851] CXX obj/third_party/blink/renderer/bindings/core/v8/bindings_core_impl/bindings_core_impl_jumbo_18.o^M[21511/24851] CXX obj/third_party/blink/renderer/bindings/core/v8/bindings_core_impl/bindings_core_impl_jumbo_18.o^M[21511/24>
In file included from gen/third_party/blink/renderer/core/input/input_jumbo_1.cc:7:
./../../3rdparty/chromium/third_party/blink/renderer/core/input/event_handler.cc: In member function 'void blink::EventHandler::ReleasePointerCapture(blink::PointerId, blink::Element*)':
./../../3rdparty/chromium/third_party/blink/renderer/core/input/event_handler.cc:1483:18: warning: variable 'subframe_element' set but not used [-Wunused-but-set-variable]
 1483 |         Element* subframe_element = nullptr;
      |                  ^~~~~~~~~~~~~~~~
^M[21560/24851] CXX obj/third_party/blink/renderer/core/animation/animation/animation_jumbo_12.o^M[21561/24851] CXX obj/third_party/blink/renderer/core/inspector/inspector/inspector_jumbo_7.o^M[21561/24851] CXX obj/third_party/blink/renderer/c>
In file included from gen/third_party/blink/renderer/core/page/page_jumbo_2.cc:7:
./../../3rdparty/chromium/third_party/blink/renderer/core/page/focus_controller.cc:342:6: warning: 'static bool blink::{anonymous}::ScopedFocusNavigation::IsSlotFallbackScopedForThisSlot(const blink::HTMLSlotElement&, const blink::Element&)' d>
  342 | bool ScopedFocusNavigation::IsSlotFallbackScopedForThisSlot(
      |      ^~~~~~~~~~~~~~~~~~~~~
./../../3rdparty/chromium/third_party/blink/renderer/core/page/focus_controller.cc:338:6: warning: 'static bool blink::{anonymous}::ScopedFocusNavigation::IsSlotFallbackScoped(const blink::Element&)' defined but not used [-Wunused-function]
  338 | bool ScopedFocusNavigation::IsSlotFallbackScoped(const Element& element) {
      |      ^~~~~~~~~~~~~~~~~~~~~
^M[21610/24851] STAMP obj/third_party/blink/renderer/modules/presentation/presentation.inputdeps.stamp^M[21611/24851] STAMP obj/third_party/blink/renderer/modules/presentation/presentation.inputdeps.stamp^M[21611/24851] CXX obj/third_party/bli>
FAILED: obj/content/browser/browser/conversion_host.o
/nix/store/jz10kjr0lnhynwxnrzv4kcwbjs5s0ri8-gcc-wrapper-10.3.0/bin/g++ -MMD -MF obj/content/browser/browser/conversion_host.o.d -DUSE_UDEV -DUSE_AURA=1 -DUSE_NSS_CERTS=1 -DUSE_OZONE=1 -DOFFICIAL_BUILD -DTOOLKIT_QT -D_FILE_OFFSET_BITS=64 -D_LAR>
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
^M[21715/24851] CXX obj/content/browser/browser/browser_main_loop.o^M[21716/24851] CXX obj/content/browser/browser/browser_context.o^M[21717/24851] CXX obj/content/browser/browser/frame_connected_bluetooth_devices.o^M[21718/24851] CXX obj/cont>
ninja: build stopped: subcommand failed.
make[3]: *** [Makefile.gn_run:368: run_ninja] Error 1
make[3]: Leaving directory '/build/source/src/core'
make[2]: *** [Makefile:82: sub-gn_run-pro-make_first] Error 2
make[2]: Leaving directory '/build/source/src/core'
make[1]: *** [Makefile:80: sub-core-make_first] Error 2
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:49: sub-src-make_first] Error 2
```
Here is the [full log](https://gist.github.com/IvarWithoutBones/067a98bdcf96f3a99ecf462f7cf4b335). There's some strange symbols in there, not entirely sure what caused that. It's just the `nix log` dumped to a file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#qt5.qtwebengine`

### Additional context
Noticed this while running `nixpkgs-review` on #164597, took a few hours of 100% CPU usage to get to the issue. A quick search for pull requests mentioning `qtwebengine` shows no obvious culprit.

### Notify maintainers
@matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.14, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220311_d532269`
 - channels(ivv-ssh): `"home-manager, nixpkgs-21.11pre295944.0747387223e"`
 - channels(ivv): `"home-manager, nixpkgs"`
 - channels(root): `"nixos-22.05pre345234.b2737d4980a"`
 - nixpkgs: `/home/ivv/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164738
