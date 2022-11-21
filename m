From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Add module system WIP
Date: Mon, 21 Nov 2022 15:48:32 +0000
Message-ID: <202204.patch.422e8a080d77@nixpkgs.nixlore.dev>
In-Reply-To: <202204@nixpkgs.nixlore.dev>
References: <202204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202204/commits/422e8a080d7706fba4413190e82ec9058e26423a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/manual.xml                             |  4 +
 doc/module-system/module-system.chapter.md | 87 ++++++++++++++++++++++
 doc/module-system/reference.section.md     | 10 +++
 3 files changed, 101 insertions(+)
 create mode 100644 doc/module-system/module-system.chapter.md
 create mode 100644 doc/module-system/reference.section.md

diff --git a/doc/manual.xml b/doc/manual.xml
index ccbaf40586d1..4b6fa8215e46 100644
--- a/doc/manual.xml
+++ b/doc/manual.xml
@@ -11,7 +11,11 @@
   <xi:include href="using/configuration.chapter.xml" />
   <xi:include href="using/overlays.chapter.xml" />
   <xi:include href="using/overrides.chapter.xml" />
+ </part>
+ <part>
+  <title>Nixpkgs <code>lib</code></title>
   <xi:include href="functions.xml" />
+  <xi:include href="module-system/module-system.chapter.xml" />
  </part>
  <part>
   <title>Standard environment</title>
diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
new file mode 100644
index 000000000000..0204d699fa5e
--- /dev/null
+++ b/doc/module-system/module-system.chapter.md
@@ -0,0 +1,87 @@
+
+# Module System {#module-system}
+
+## Introduction {#module-system-introduction}
+
+The module system is a language for handling configuration, implemented as a Nix library.
+
+It extends plain Nix values with the following aspects:
+
+ - Merging separate configuration values into one
+ - Runtime type checking
+ - Documentation
+
+From these aspects, use cases emerge:
+
+ - Reusable modules that embody configuration knowledge
+ - Separation of concerns, separation into files
+
+It was originally written with the goal of supporting NixOS, but numerous other configuration systems use it too.
+
+## Module Evaluation {#module-system-evaluation}
+
+The core responsibility of the module system is to turn a list of modules into a single configuration. This is implemented by the [`evalModules`](#fun-evalModules) function and its dependencies.
+
+The process can be thought of as follows.
+
+ - take the raw module expressions,
+ - unify the module syntax,
+ - unify the module syntax of `imports`
+ - merge the option declarations
+ - merge the config definitions
+ - return the configuration, metadata and extension method
+
+However, because Nix is a lazy language, the control flow is more flexible than that, allowing more information to be accessed, that would not be possible in a strictly sequential process.
+
+Oversimplifying, this code captures the essence of `config`: a fixed point.
+
+```nix
+let module = config: { a = config.b; b = 1; };
+    evalModule = f: let x = f x; in x;
+in evalModule module
+```
+
+## Module Unification {#module-system-module-unification}
+
+A module can be represented by multiple syntaxes. The most basic syntax is that of a shorthand module, which is just an attribute set of configuration values.
+
+Example:
+
+```nix
+{
+  foo = {
+    enable = true;
+  };
+}
+```
+
+Because this attribute set does not contain the attributes `config` or `options` in its attributes, this is translated internally to:
+
+```nix
+{ ... }: {
+  config = {
+    foo = {
+      enable = true;
+    };
+  };
+}
+```
+
+## Module `imports` Resolution
+
+TBD
+
+## Module Option Declaration Merging
+
+TBD
+
+## Module Config Value Merging
+
+TBD
+
+
+
+```{=docbook}
+<xi:include xmlns:xi="http://www.w3.org/2001/XInclude" href="reference.section.xml" />
+```
+
diff --git a/doc/module-system/reference.section.md b/doc/module-system/reference.section.md
new file mode 100644
index 000000000000..4b7ec911918f
--- /dev/null
+++ b/doc/module-system/reference.section.md
@@ -0,0 +1,10 @@
+
+## Module System Function Reference
+
+### `evalModules` {#fun-evalModules}
+
+### `mkOption` {#fun-mkOption}
+
+### `types.submodule` {#fun-types-submodule}
+
+### `types.submoduleWith` {#fun-types-submoduleWith}
