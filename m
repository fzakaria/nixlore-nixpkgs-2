From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d2: init at 0.0.13
Date: Wed, 23 Nov 2022 02:21:57 +0000
Message-ID: <202461.patch.6665a545465f@nixpkgs.nixlore.dev>
In-Reply-To: <202461@nixpkgs.nixlore.dev>
References: <202461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202461/commits/6665a545465f3d2504e44db367543027501f8fc0
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/d2/default.nix  | 56 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/tools/misc/d2/default.nix

diff --git a/pkgs/tools/misc/d2/default.nix b/pkgs/tools/misc/d2/default.nix
new file mode 100644
index 000000000000..ffd6bc0e3102
--- /dev/null
+++ b/pkgs/tools/misc/d2/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, git
+, testers
+, d2
+}:
+
+buildGoModule rec {
+  pname = "d2";
+  version = "0.0.13";
+
+  src = fetchFromGitHub {
+    owner = "terrastruct";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-2abGQmgwqxWFk7NScdgfEjRYZF2rw8kxTKRwcl2LRg0=";
+  };
+
+  vendorHash = "sha256-/BEl4UqOL4Ux7I2eubNH2YGGl4DxntpI5WN9ggvYu80=";
+
+  nativeBuildInputs = [ git ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X oss.terrastruct.com/d2/lib/version.Version=${version}"
+  ];
+
+  excludedPackages = [ "./e2etests/report" ];
+
+  preCheck =
+    let
+      skippedTests = [
+        "TestCompile"
+        "TestExport"
+        "TestDelete"
+        "TestMove"
+        "TestSet"
+        "TestE2E"
+      ];
+    in
+    ''
+      # Disable flaky tests
+      buildFlagsArray+=("-run" "[^(${builtins.concatStringsSep "|" skippedTests})]")
+    '';
+
+  passthru.tests.version = testers.testVersion { package = d2; };
+
+  meta = with lib; {
+    homepage = "https://d2lang.com/";
+    description = "A modern diagram scripting language that turns text to diagrams";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ aaronjheng ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c841d8b933da..1091fe1c3a10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -590,6 +590,8 @@ with pkgs;
 
   credslayer = callPackage ../tools/security/credslayer { };
 
+  d2 = callPackage ../tools/misc/d2 { };
+
   device-tree_rpi = callPackage ../os-specific/linux/device-tree/raspberrypi.nix {};
 
   devour = callPackage ../tools/X11/devour {};
