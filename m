From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alertmanager-executor: use by-name and vendorHash
Date: Wed, 31 Aug 2022 14:28:16 +0000
Message-ID: <189119.patch.800f5216beb6@nixpkgs.nixlore.dev>
In-Reply-To: <189119@nixpkgs.nixlore.dev>
References: <189119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189119/commits/800f5216beb6497a9a749922d3e8fbbcddecb51a
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../al/alertmanager-executor/package.nix      | 45 +++++++++++++++++++
 .../alertmanager-executor/default.nix         | 45 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/al/alertmanager-executor/package.nix
 delete mode 100644 pkgs/servers/monitoring/alertmanager-executor/default.nix

diff --git a/pkgs/by-name/al/alertmanager-executor/package.nix b/pkgs/by-name/al/alertmanager-executor/package.nix
new file mode 100644
index 000000000000..c6597f0f51f7
--- /dev/null
+++ b/pkgs/by-name/al/alertmanager-executor/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  nixosTests,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "alertmanager-executor";
+  version = "unstable-2022-02-04";
+
+  src = fetchFromGitHub {
+    owner = "imgix";
+    repo = "prometheus-am-executor";
+    rev = "d43ae740ade7641258cc13c4ef2b9c19e7c63fc2";
+    hash = "sha256-TJIh+mNBTOauheIlC4O6FI5xBzmcXgMyVA+zUFyYY/4=";
+  };
+
+  vendorHash = "sha256-NUu97fpCw1YPyRyHq4+sX9IiSHb3ALlx8yo4zvppP/A=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share
+    cp -r $src/examples $out/share/
+  '';
+
+  passthru.tests.alertmanager-executor = nixosTests.alertmanager-executor;
+
+  meta = with lib; {
+    description = "Execute command based on Prometheus alerts";
+    longDescription = ''
+      The prometheus-am-executor is a HTTP server that receives alerts from the
+      Prometheus Alertmanager and executes a given command with alert details
+      set as environment variables.
+    '';
+    homepage = "https://github.com/imgix/prometheus-am-executor";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ mmilata ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/servers/monitoring/alertmanager-executor/default.nix b/pkgs/servers/monitoring/alertmanager-executor/default.nix
deleted file mode 100644
index 9953e4f8fd5d..000000000000
--- a/pkgs/servers/monitoring/alertmanager-executor/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  nixosTests,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "alertmanager-executor";
-  version = "unstable-2022-02-04";
-
-  src = fetchFromGitHub {
-    owner = "imgix";
-    repo = "prometheus-am-executor";
-    rev = "d43ae740ade7641258cc13c4ef2b9c19e7c63fc2";
-    sha256 = "sha256-TJIh+mNBTOauheIlC4O6FI5xBzmcXgMyVA+zUFyYY/4=";
-  };
-
-  vendorSha256 = "sha256-NUu97fpCw1YPyRyHq4+sX9IiSHb3ALlx8yo4zvppP/A=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  postInstall = ''
-    mkdir -p $out/share
-    cp -r $src/examples $out/share/
-  '';
-
-  passthru.tests.alertmanager-executor = nixosTests.alertmanager-executor;
-
-  meta = with lib; {
-    description = "Execute command based on Prometheus alerts";
-    longDescription = ''
-      The prometheus-am-executor is a HTTP server that receives alerts from the
-      Prometheus Alertmanager and executes a given command with alert details
-      set as environment variables.
-    '';
-    homepage = "https://github.com/imgix/prometheus-am-executor";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ mmilata ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e3dabb885b5..b09635fdb986 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12103,8 +12103,6 @@ with pkgs;
 
   alfred = callPackage ../os-specific/linux/batman-adv/alfred.nix { };
 
-  alertmanager-executor = callPackage ../servers/monitoring/alertmanager-executor { };
-
   alsa-utils = callPackage ../by-name/al/alsa-utils/package.nix {
     fftw = fftwFloat;
   };
