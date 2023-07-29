From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qcal: init at 0.9.1
Date: Sat, 29 Jul 2023 14:37:11 +0000
Message-ID: <246058.patch.ad02936be1d7@nixpkgs.nixlore.dev>
In-Reply-To: <246058@nixpkgs.nixlore.dev>
References: <246058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246058/commits/ad02936be1d79dedea64dc8c202308c7df1b899e
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/qcal/default.nix | 36 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/networking/qcal/default.nix

diff --git a/pkgs/tools/networking/qcal/default.nix b/pkgs/tools/networking/qcal/default.nix
new file mode 100644
index 000000000000..efb06fd1be6d
--- /dev/null
+++ b/pkgs/tools/networking/qcal/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildGoModule
+, fetchFromSourcehut
+}:
+
+buildGoModule rec {
+  pname = "qcal";
+  version = "0.9.1";
+  src = fetchFromSourcehut {
+    owner = "~psic4t";
+    repo = "qcal";
+    rev = version;
+    hash = "sha256-Rj806cKCFxWB8X4EiKvyZ5/xACw+VVbo9hv8AJiB0S4=";
+  };
+  vendorHash = "sha256-ntpSj3Ze7n1sMIMojaESi4tQtx+mrA0aiv3+MQetjZI=";
+
+  # Replace "config-sample.json" in error message with the absolute path
+  # to that config file in the nix store
+  preBuild = ''
+    substituteInPlace helpers.go \
+      --replace " config-sample.json " " $out/share/config-sample.json "
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share
+    cp config-sample.json $out/share/
+  '';
+
+  meta = with lib; {
+    description = "CLI calendar application for CalDAV servers written in Go";
+    homepage = "https://git.sr.ht/~psic4t/qcal";
+    license = licenses.gpl3;
+    mainProgram = "qcal";
+    maintainers = with maintainers; [ antonmosich ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ed1020bb6e1..45d223efb49e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26948,6 +26948,8 @@ with pkgs;
 
   radicale = radicale3;
 
+  qcal = callPackage ../tools/networking/qcal/default.nix { };
+
   rake = callPackage ../development/tools/build-managers/rake { };
 
   rakkess = callPackage ../development/tools/rakkess { };
