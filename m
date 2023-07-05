From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Documentation for buildZigPackage
Date: Wed, 05 Jul 2023 18:39:50 +0000
Message-ID: <241741.patch.277aa4934ea6@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741/commits/277aa4934ea65154b60ae5384a492c702e3db01b
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 doc/languages-frameworks/index.md       |  1 +
 doc/languages-frameworks/zig.section.md | 35 +++++++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 doc/languages-frameworks/zig.section.md

diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
index cdbf08f1791b..4d5a159cac26 100644
--- a/doc/languages-frameworks/index.md
+++ b/doc/languages-frameworks/index.md
@@ -42,4 +42,5 @@ swift.section.md
 texlive.section.md
 titanium.section.md
 vim.section.md
+zig.section.md
 ```
diff --git a/doc/languages-frameworks/zig.section.md b/doc/languages-frameworks/zig.section.md
new file mode 100644
index 000000000000..3e04f8764cb7
--- /dev/null
+++ b/doc/languages-frameworks/zig.section.md
@@ -0,0 +1,35 @@
+# Zig {#zig}
+
+## Overview {#zig-overview}
+
+The Zig compiler and a builder function are available in Nixpkgs.
+
+## Zig program packages in Nixpkgs {#zig-program-packages-in-nixpkgs}
+
+Zig programs can be built using `buildZigPackage`. This builder function is available under any Zig compiler version.
+
+The following example shows a Zig program. It uses Zig 0.9.
+`buildZigPackage` *always* uses `-Drelease-safe -Dcpu=baseline` flags.
+
+```nix
+{ lib, fetchFromGitHub, zig_0_9 }:
+
+zig_0_9.buildZigPackage rec {
+  pname = "colorstorm";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "benbusby";
+    repo = "colorstorm";
+    rev = "v${version}";
+    hash = "sha256-6+P+QQpP1jxsydqhVrZkjl1gaqNcx4kS2994hOBhtu8=";
+  };
+}
+```
+
+## `buildZigPackage` parameters {#buildzigpackage-parameters}
+
+All parameters from `stdenv.mkDerivation` function are still supported. The
+following are specific to `buildZigPackage`:
+
+* `zigBuildFlags`: A list of strings holding the build flags passed to Zig compiler. By default it is empty.
