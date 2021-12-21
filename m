From: "luhuaei" <luhuaei@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] besttrace: init at 1.3.2
Date: Tue, 21 Dec 2021 12:24:37 +0000
Message-ID: <151567.patch.717d16ca6802@nixpkgs.nixlore.dev>
In-Reply-To: <151567@nixpkgs.nixlore.dev>
References: <151567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151567/commits/717d16ca6802820a30e692981dd2cfd38947d913
X-GitHub-Login: luhuaei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/besttrace/default.nix | 29 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/networking/besttrace/default.nix

diff --git a/pkgs/tools/networking/besttrace/default.nix b/pkgs/tools/networking/besttrace/default.nix
new file mode 100644
index 000000000000..cc939dcd739a
--- /dev/null
+++ b/pkgs/tools/networking/besttrace/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchzip }:
+
+stdenv.mkDerivation rec {
+  pname = "besttrace";
+  version = "1.3.2";
+
+  src = fetchzip {
+    url = "https://cdn.ipip.net/17mon/besttrace4linux.zip";
+    sha256 = "sha256-uRRZ5nNUg0MyK2ZRCZeAYi2P2UHyxUHFNTzgnU+I8gY=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp besttrace $out/bin
+    chmod +x $out/bin/besttrace
+  '';
+
+  postFixup = ''
+    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/bin/besttrace
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.ipip.net/product/client.html#besttrace";
+    description = "IPIP.net 开发的加强版 traceroute，附带链路可视化";
+    license = "custom";
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4383671e3890..ff59bcfe2050 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10295,6 +10295,8 @@ with pkgs;
 
   traceroute = callPackage ../tools/networking/traceroute { };
 
+  besttrace = callPackage ../tools/networking/besttrace { };
+
   tracebox = callPackage ../tools/networking/tracebox { };
 
   tracefilegen = callPackage ../development/tools/analysis/garcosim/tracefilegen { };
