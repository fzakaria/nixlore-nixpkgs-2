From: "GenericNerdyUsername" <genericnerdyusername@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d2-lang: init at 0.0.13
Date: Sat, 26 Nov 2022 13:09:49 +0000
Message-ID: <203061.patch.a634df437c88@nixpkgs.nixlore.dev>
In-Reply-To: <203061@nixpkgs.nixlore.dev>
References: <203061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203061/commits/a634df437c8852966348d1d4226a9cdf61b11a29
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/d2-lang/default.nix       |  31 ++++
 .../graphics/d2-lang/omit-host-fix.patch      | 164 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 197 insertions(+)
 create mode 100644 pkgs/tools/graphics/d2-lang/default.nix
 create mode 100644 pkgs/tools/graphics/d2-lang/omit-host-fix.patch

diff --git a/pkgs/tools/graphics/d2-lang/default.nix b/pkgs/tools/graphics/d2-lang/default.nix
new file mode 100644
index 000000000000..6b3c9bc71ae7
--- /dev/null
+++ b/pkgs/tools/graphics/d2-lang/default.nix
@@ -0,0 +1,31 @@
+{ fetchFromGitHub
+, buildGoModule
+, git
+, lib
+}:
+buildGoModule rec {
+  pname = "d2-lang";
+  version = "v0.0.13";
+
+  vendorHash = "sha256-/BEl4UqOL4Ux7I2eubNH2YGGl4DxntpI5WN9ggvYu80=";
+  nativeBuildInputs = [ git ];
+  postInstall = "rm $out/bin/{report,d2plugin-dagre}";
+
+  patches = [ ./omit-host-fix.patch ];
+  src = fetchFromGitHub {
+    owner = "terrastruct";
+    repo = "d2";
+    rev = version;
+    hash = "sha256-2abGQmgwqxWFk7NScdgfEjRYZF2rw8kxTKRwcl2LRg0=";
+  };
+
+  meta = {
+    license = lib.licenses.mpl20;
+    homepage = "https://d2lang.com";
+    description = "Declarative diagramming tool";
+    longDescription = ''
+      D2 is a domain-specific language (DSL) that stands for Declarative Diagramming.
+      Declarative, as in, you describe what you want diagrammed, it generates the image.
+      '';
+  };
+}
diff --git a/pkgs/tools/graphics/d2-lang/omit-host-fix.patch b/pkgs/tools/graphics/d2-lang/omit-host-fix.patch
new file mode 100644
index 000000000000..922d7815856d
--- /dev/null
+++ b/pkgs/tools/graphics/d2-lang/omit-host-fix.patch
@@ -0,0 +1,164 @@
+diff --git a/e2etests/testdata/stable/images/dagre/board.exp.json b/e2etests/testdata/stable/images/dagre/board.exp.json
+index e56ad31..7ab6a06 100644
+--- a/e2etests/testdata/stable/images/dagre/board.exp.json
++++ b/e2etests/testdata/stable/images/dagre/board.exp.json
+@@ -29,6 +29,7 @@
+         "Host": "icons.terrastruct.com",
+         "Path": "/essentials/004-picture.svg",
+         "RawPath": "",
++        "OmitHost": false,
+         "ForceQuery": false,
+         "RawQuery": "",
+         "Fragment": "",
+@@ -78,6 +79,7 @@
+         "Host": "icons.terrastruct.com",
+         "Path": "/essentials/004-picture.svg",
+         "RawPath": "",
++        "OmitHost": false,
+         "ForceQuery": false,
+         "RawQuery": "",
+         "Fragment": "",
+diff --git a/e2etests/testdata/stable/images/elk/board.exp.json b/e2etests/testdata/stable/images/elk/board.exp.json
+index 17b1d23..4b04423 100644
+--- a/e2etests/testdata/stable/images/elk/board.exp.json
++++ b/e2etests/testdata/stable/images/elk/board.exp.json
+@@ -29,6 +29,7 @@
+         "Host": "icons.terrastruct.com",
+         "Path": "/essentials/004-picture.svg",
+         "RawPath": "",
++        "OmitHost": false,
+         "ForceQuery": false,
+         "RawQuery": "",
+         "Fragment": "",
+@@ -78,6 +79,7 @@
+         "Host": "icons.terrastruct.com",
+         "Path": "/essentials/004-picture.svg",
+         "RawPath": "",
++        "OmitHost": false,
+         "ForceQuery": false,
+         "RawQuery": "",
+         "Fragment": "",
+diff --git a/e2etests/testdata/stable/investigate/dagre/board.exp.json b/e2etests/testdata/stable/investigate/dagre/board.exp.json
+index 4c21655..6b23797 100644
+--- a/e2etests/testdata/stable/investigate/dagre/board.exp.json
++++ b/e2etests/testdata/stable/investigate/dagre/board.exp.json
+@@ -447,6 +447,7 @@
+         "Host": "icons.terrastruct.com",
+         "Path": "/essentials/time.svg",
+         "RawPath": "",
++        "OmitHost": false,
+         "ForceQuery": false,
+         "RawQuery": "",
+         "Fragment": "",
+@@ -534,6 +535,7 @@
+         "Host": "icons.terrastruct.com",
+         "Path": "/essentials/time.svg",
+         "RawPath": "",
++        "OmitHost": false,
+         "ForceQuery": false,
+         "RawQuery": "",
+         "Fragment": "",
+diff --git a/e2etests/testdata/stable/investigate/elk/board.exp.json b/e2etests/testdata/stable/investigate/elk/board.exp.json
+index 143daff..f7acfe6 100644
+--- a/e2etests/testdata/stable/investigate/elk/board.exp.json
++++ b/e2etests/testdata/stable/investigate/elk/board.exp.json
+@@ -447,6 +447,7 @@
+         "Host": "icons.terrastruct.com",
+         "Path": "/essentials/time.svg",
+         "RawPath": "",
++        "OmitHost": false,
+         "ForceQuery": false,
+         "RawQuery": "",
+         "Fragment": "",
+@@ -534,6 +535,7 @@
+         "Host": "icons.terrastruct.com",
+         "Path": "/essentials/time.svg",
+         "RawPath": "",
++        "OmitHost": false,
+         "ForceQuery": false,
+         "RawQuery": "",
+         "Fragment": "",
+diff --git a/testdata/d2compiler/TestCompile/basic_icon.exp.json b/testdata/d2compiler/TestCompile/basic_icon.exp.json
+index 400adef..5e91150 100644
+--- a/testdata/d2compiler/TestCompile/basic_icon.exp.json
++++ b/testdata/d2compiler/TestCompile/basic_icon.exp.json
+@@ -133,6 +133,7 @@
+             "Host": "icons.terrastruct.com",
+             "Path": "/essentials/004-picture.svg",
+             "RawPath": "",
++            "OmitHost": false,
+             "ForceQuery": false,
+             "RawQuery": "",
+             "Fragment": "",
+diff --git a/testdata/d2compiler/TestCompile/image_dimensions.exp.json b/testdata/d2compiler/TestCompile/image_dimensions.exp.json
+index 941ac98..7b54080 100644
+--- a/testdata/d2compiler/TestCompile/image_dimensions.exp.json
++++ b/testdata/d2compiler/TestCompile/image_dimensions.exp.json
+@@ -230,6 +230,7 @@
+             "Host": "icons.terrastruct.com",
+             "Path": "/essentials/004-picture.svg",
+             "RawPath": "",
++            "OmitHost": false,
+             "ForceQuery": false,
+             "RawQuery": "",
+             "Fragment": "",
+diff --git a/testdata/d2compiler/TestCompile/image_style.exp.json b/testdata/d2compiler/TestCompile/image_style.exp.json
+index 560a8af..61149d1 100644
+--- a/testdata/d2compiler/TestCompile/image_style.exp.json
++++ b/testdata/d2compiler/TestCompile/image_style.exp.json
+@@ -214,6 +214,7 @@
+             "Host": "icons.terrastruct.com",
+             "Path": "/essentials/004-picture.svg",
+             "RawPath": "",
++            "OmitHost": false,
+             "ForceQuery": false,
+             "RawQuery": "",
+             "Fragment": "",
+diff --git a/testdata/d2compiler/TestCompile/reserved_icon_near_style.exp.json b/testdata/d2compiler/TestCompile/reserved_icon_near_style.exp.json
+index f680476..766377c 100644
+--- a/testdata/d2compiler/TestCompile/reserved_icon_near_style.exp.json
++++ b/testdata/d2compiler/TestCompile/reserved_icon_near_style.exp.json
+@@ -364,6 +364,7 @@
+             "Host": "",
+             "Path": "orange",
+             "RawPath": "",
++            "OmitHost": false,
+             "ForceQuery": false,
+             "RawQuery": "",
+             "Fragment": "",
+diff --git a/testdata/d2exporter/TestExport/shape/image_dimensions.exp.json b/testdata/d2exporter/TestExport/shape/image_dimensions.exp.json
+index cc127dd..7b70bf1 100644
+--- a/testdata/d2exporter/TestExport/shape/image_dimensions.exp.json
++++ b/testdata/d2exporter/TestExport/shape/image_dimensions.exp.json
+@@ -29,6 +29,7 @@
+         "Host": "icons.terrastruct.com",
+         "Path": "/essentials/004-picture.svg",
+         "RawPath": "",
++        "OmitHost": false,
+         "ForceQuery": false,
+         "RawQuery": "",
+         "Fragment": "",
+diff --git a/testdata/d2oracle/TestMove/slice_style.exp.json b/testdata/d2oracle/TestMove/slice_style.exp.json
+index ffeedab..0bc79cd 100644
+--- a/testdata/d2oracle/TestMove/slice_style.exp.json
++++ b/testdata/d2oracle/TestMove/slice_style.exp.json
+@@ -227,6 +227,7 @@
+             "Host": "icons.terrastruct.com",
+             "Path": "/essentials/142-target.svg",
+             "RawPath": "",
++            "OmitHost": false,
+             "ForceQuery": false,
+             "RawQuery": "",
+             "Fragment": "",
+diff --git a/testdata/d2oracle/TestSet/icon.exp.json b/testdata/d2oracle/TestSet/icon.exp.json
+index 675c038..c1aa30e 100644
+--- a/testdata/d2oracle/TestSet/icon.exp.json
++++ b/testdata/d2oracle/TestSet/icon.exp.json
+@@ -128,6 +128,7 @@
+             "Host": "icons.terrastruct.com",
+             "Path": "/essentials/087-menu.svg",
+             "RawPath": "",
++            "OmitHost": false,
+             "ForceQuery": false,
+             "RawQuery": "",
+             "Fragment": "",
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d524ae61b3a..f12ffd14cfe1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6349,6 +6349,8 @@ with pkgs;
 
   conform = callPackage ../applications/version-management/git-and-tools/conform { };
 
+  d2-lang = callPackage ../tools/graphics/d2-lang {};
+
   easeprobe = callPackage ../tools/misc/easeprobe { };
 
   emscripten = callPackage ../development/compilers/emscripten {
