From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.tensorflow-io: try using rules_python 0.17.3
Date: Sat, 28 Jan 2023 19:40:47 +0000
Message-ID: <213214.patch.45de63f19493@nixpkgs.nixlore.dev>
In-Reply-To: <213214@nixpkgs.nixlore.dev>
References: <213214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213214/commits/45de63f19493f39cb8cb3c297f8cf075ce20b0d5
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow-io/default.nix  | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-io/default.nix b/pkgs/development/python-modules/tensorflow-io/default.nix
index ebe830ddb5bb..09b0f474f273 100644
--- a/pkgs/development/python-modules/tensorflow-io/default.nix
+++ b/pkgs/development/python-modules/tensorflow-io/default.nix
@@ -20,10 +20,25 @@ let
       rev = "v${version}";
       hash = "sha256-SeXw9MES7tyMQ34jR9NHtO3S+y6nsvU6z0JCjj0r6Mk=";
     };
-    postPatch = ''
-      # Pins 5.1.1, we've got 5.4.0
-      rm -f .bazelversion
-    '';
+    postPatch =
+      let
+        rulesPython.oldRef = "aa96a691d3a8177f3215b14b0edc9641787abaaa30363a080165d06ab65e1161";
+        rulesPython.newRef = "8c15896f6686beb5c631a4459a3aa8392daccaab805ea899c9d14215074b60ef";
+        rulesPython.oldUrl = "https://github.com/bazelbuild/rules_python/releases/download/0.0.1/rules_python-0.0.1.tar.gz";
+        rulesPython.newUrl = "https://github.com/bazelbuild/rules_python/archive/refs/tags/0.17.3.tar.gz";
+        rulesPython.insertAfter = ''name = "rules_python"'';
+        rulesPython.insertStripPrefix = ''strip_prefix = "rules_python-0.17.3",'';
+      in
+      ''
+        # Pins 5.1.1, we've got 5.4.0
+        rm -f .bazelversion
+
+        substituteInPlace WORKSPACE \
+          --replace "${rulesPython.oldRef}" "${rulesPython.newRef}" \
+          --replace "${rulesPython.oldUrl}" "${rulesPython.newUrl}"
+        sed -i '/${rulesPython.insertAfter}/a ${rulesPython.insertStripPrefix}' WORKSPACE 
+        sed -i 's/^.*rules_python-0.0.1.*$//' WORKSPACE
+      '';
 
     nativeBuildInputs = [
       setuptools
