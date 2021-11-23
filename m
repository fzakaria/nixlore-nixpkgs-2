From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mesonShlibsToStaticHook: init
Date: Tue, 23 Nov 2021 18:52:23 +0000
Message-ID: <147171.patch.a85b87ed8855@nixpkgs.nixlore.dev>
In-Reply-To: <147171@nixpkgs.nixlore.dev>
References: <147171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147171/commits/a85b87ed88555aa760be5e116966303608aee78f
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/meson-shlibs-to-static.sh     | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 +++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/meson-shlibs-to-static.sh

diff --git a/pkgs/build-support/setup-hooks/meson-shlibs-to-static.sh b/pkgs/build-support/setup-hooks/meson-shlibs-to-static.sh
new file mode 100644
index 000000000000..6b357a6dc025
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/meson-shlibs-to-static.sh
@@ -0,0 +1,21 @@
+preConfigurePhases+=" mesonShlibsToStaticPhase"
+
+mesonShlibsToStaticPhase() {
+    runHook preMesonShlibsToStatic
+	replaceMesonFunction() {
+		foundFiles=$(find . -name "meson.build" -exec grep -El "	* *$1 *\(" {} \;)
+		for mesonFile in $foundFiles
+		do
+			echo "$mesonFile";
+			cp "$mesonFile" "$mesonFile.tmp_file_mesonShlibsToStaticPhase"
+			sed -i -E "s=(	* *)$1( *)\(=\1$2(\2=g" "$mesonFile";
+			echo -n "[meson-shlibs-to-static] applied patch : "
+			diff -u "$mesonFile.tmp_file_mesonShlibsToStaticPhase" "$mesonFile" || echo ""
+			rm -f "$mesonFile.tmp_file_mesonShlibsToStaticPhase"
+		done
+	}
+	replaceMesonFunction "shared_library" "static_library"
+	replaceMesonFunction "shared_module" "static_library"
+
+    runHook postMesonShlibsToStatic
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24b91291488a..d7cb3e3f46ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -132,6 +132,13 @@ with pkgs;
       ../build-support/setup-hooks/autoreconf.sh
   ) { };
 
+  mesonShlibsToStaticHook = callPackage (
+      { makeSetupHook }:
+      makeSetupHook
+        { deps = []; }
+        ../build-support/setup-hooks/meson-shlibs-to-static.sh
+  ) { };
+
   autoreconfHook264 = autoreconfHook.override {
     autoconf = autoconf264;
     automake = automake111x;
