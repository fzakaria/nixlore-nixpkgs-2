From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kodi.packages.arrow: init at 1.0.3.1
Date: Sun, 16 Jan 2022 14:46:21 +0000
Message-ID: <155225.patch.a1ed2b8400f0@nixpkgs.nixlore.dev>
In-Reply-To: <155225@nixpkgs.nixlore.dev>
References: <155225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155225/commits/a1ed2b8400f043effcaeeebb6c1a2065c8e09372
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/arrow/default.nix       | 30 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/video/kodi/addons/arrow/default.nix

diff --git a/pkgs/applications/video/kodi/addons/arrow/default.nix b/pkgs/applications/video/kodi/addons/arrow/default.nix
new file mode 100644
index 000000000000..bca61e902eb7
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/arrow/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildKodiAddon, fetchzip, addonUpdateScript, dateutil, typing_extensions }:
+buildKodiAddon rec {
+  pname = "arrow";
+  namespace = "script.module.arrow";
+  version = "1.0.3.1";
+
+  src = fetchzip {
+    url = "https://mirrors.kodi.tv/addons/matrix/${namespace}/${namespace}-${version}.zip";
+    sha256 = "0xa16sb2hls59l4gsg1xwb1qbkhcvbykq02l05n5rcm0alg80l3l";
+  };
+
+  propagatedBuildInputs = [
+    dateutil
+    typing_extensions
+  ];
+
+  passthru = {
+    pythonPath = "lib";
+    updateScript = addonUpdateScript {
+      attrPath = "kodi.packages.arrow";
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/razzeee/script.module.arrow";
+    description = "Better dates & times for Python";
+    license = licenses.asl20;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index 3dad14e2f047..90f12a65538a 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -166,4 +166,5 @@ let self = rec {
 
   typing_extensions = callPackage ../applications/video/kodi/addons/typing_extensions { };
 
+  arrow = callPackage ../applications/video/kodi/addons/arrow { };
 }; in self
