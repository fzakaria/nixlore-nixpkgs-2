From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] nixos: document official evalSystemConfiguration lib function
Date: Tue, 14 Mar 2023 03:48:48 +0000
Message-ID: <221109.patch.bfc058330068@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109/commits/bfc05833006839dbbda5dd232116fff4e1c291d8
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/lib-modules-eval.section.md   | 33 +++++++++++++++++++
 .../development/source-layout.chapter.md      | 33 +++++++++++++++++++
 .../development/writing-modules.chapter.md    |  6 +---
 3 files changed, 67 insertions(+), 5 deletions(-)
 create mode 100644 nixos/doc/manual/development/lib-modules-eval.section.md
 create mode 100644 nixos/doc/manual/development/source-layout.chapter.md

diff --git a/nixos/doc/manual/development/lib-modules-eval.section.md b/nixos/doc/manual/development/lib-modules-eval.section.md
new file mode 100644
index 000000000000..500fdcbf908f
--- /dev/null
+++ b/nixos/doc/manual/development/lib-modules-eval.section.md
@@ -0,0 +1,33 @@
+# Modules Evalutation {#sec-modules-evaluation}
+
+To evaluate a user's configuration on top of all of NixOS' `baseModules`,
+the [`nixos/lib/default.nix`][nixos-lib-default] file exposes the public
+`evalSystemConfiguration` function.
+
+`evalSystemConfiguration` is implemented in [`nixos/lib/eval-config-system.nix`]
+and it is the official entrypoint for evaluating a standard NixOS system configuration.
+
+All user configuration or additional module implementations is passed as modules
+to its `modules` parameter or is imported via `imports` inside these modules.
+
+Things that should be made available for `imports` can't be, themselves, provisioned
+via modules. Inside the module evaluation, resolving `imports` is a preprocessing
+step that happens prior to the evaluation. That means at the time of `imports`
+resolution, module system values are not yet available.
+
+To solve this chicken-and-egg problem, a special parameter, `specialArgs` can
+be passed to `evalSystemConfiguration` exclusively to pass items to modules
+that should be made available for `imports`.
+
+These `specialArgs` can be destructured in the same way as `config._module.args`.
+However, unless the ability to `imports` is explicitly desired,
+`config._module.args`, which can be defined in any regular module, should be
+always preferred.
+
+`evalSystemConfiguration` returns an attribute set that represents the final
+system configuration. Thanks to the system configuration contained in `baseModules`,
+the package that represents the final system's root filesystem can be found at
+`config.system.build.toplevel`.
+
+[nixos-lib-default]: https://github.com/NixOS/nixpkgs/tree/master/nixos/lib/default.nix
+[nixos-lib-eval-config-system]: https://github.com/NixOS/nixpkgs/tree/master/nixos/lib/eval-config-system.nix
diff --git a/nixos/doc/manual/development/source-layout.chapter.md b/nixos/doc/manual/development/source-layout.chapter.md
new file mode 100644
index 000000000000..7a57c7880552
--- /dev/null
+++ b/nixos/doc/manual/development/source-layout.chapter.md
@@ -0,0 +1,33 @@
+# Source Layout {#sec-source-layout}
+
+NixOS has a modular system for declarative configuration. This system
+evluates multiple *modules* to produce the full system configuration.
+
+A standard set of modules in the [`nixos/modules`][nixos-modules-dir]
+subdirectory of the Nixpkgs tree implements the default NixOS distribution.
+
+These modules are called `baseModules` and the entire set is specified
+in the [`nixos/modules/modules-list.nix`][modules-list-file] file.
+
+Their tests, in turn, live in the [`nixos/tests`][nixos-tests-dir] subdirectory
+of the Nixpkgs tree.
+
+Furthermore, a library implements shared functionality for the use with NixOS.
+This NixOS-specific library of Nix code lives in the [`nixos/lib`][nixos-lib-dir]
+of the Nixpkgs tree.
+
+Its two main domains are module and test evaluation. These are described in
+further detail in the below sections. In addition, the library implements a
+series of helper functions that can be used in modules or tests throughout
+the [`nixos`][nixos-dir] subdirectory of the Nixpkgs tree, but they aren't a
+public interface of the library.
+
+[nixos-dir]: https://github.com/NixOS/nixpkgs/tree/master/nixos
+[nixos-modules-dir]: https://github.com/NixOS/nixpkgs/tree/master/nixos/modules
+[modules-list-file]: https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/modules-list.nix
+[nixos-lib-dir]: https://github.com/NixOS/nixpkgs/tree/master/nixos/lib
+[nixos-tests-dir]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests
+
+```{=include=} sections
+lib-modules-eval.section.md
+```
diff --git a/nixos/doc/manual/development/writing-modules.chapter.md b/nixos/doc/manual/development/writing-modules.chapter.md
index ae657458d768..bb55e549f9b6 100644
--- a/nixos/doc/manual/development/writing-modules.chapter.md
+++ b/nixos/doc/manual/development/writing-modules.chapter.md
@@ -1,11 +1,7 @@
 # Writing NixOS Modules {#sec-writing-modules}
 
-NixOS has a modular system for declarative configuration. This system
-combines multiple *modules* to produce the full system configuration.
 One of the modules that constitute the configuration is
-`/etc/nixos/configuration.nix`. Most of the others live in the
-[`nixos/modules`](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules)
-subdirectory of the Nixpkgs tree.
+`/etc/nixos/configuration.nix`.
 
 Each NixOS module is a file that handles one logical aspect of the
 configuration, such as a specific kind of hardware, a service, or
