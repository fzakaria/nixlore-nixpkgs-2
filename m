From: =?utf-8?q?Benjamin_B=C3=A4dorf?= <hello@benjaminbaedorf.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add UHK agent v1.5.16
Date: Fri, 05 Nov 2021 19:16:36 +0000
Message-ID: <144781.patch.0978f42045fe@nixpkgs.nixlore.dev>
In-Reply-To: <144781@nixpkgs.nixlore.dev>
References: <144781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144781/commits/0978f42045fe1733f9994aa4ab9b00b1206b1c7f
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/uhk-agent/default.nix | 44 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/misc/uhk-agent/default.nix

diff --git a/pkgs/tools/misc/uhk-agent/default.nix b/pkgs/tools/misc/uhk-agent/default.nix
new file mode 100644
index 000000000000..04277d5f26fa
--- /dev/null
+++ b/pkgs/tools/misc/uhk-agent/default.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, bash, appimage-run }:
+let
+  uhk-agent-bin = stdenv.mkDerivation rec {
+    pname = "uhk-agent-bin";
+    version = "1.5.16";
+    src = builtins.fetchurl {
+      url = "https://github.com/UltimateHackingKeyboard/agent/releases/download/v1.5.16/UHK.Agent-1.5.16-linux-x86_64.AppImage";
+      sha256 = "sha256:02569smxbn3fr1nhbj7sg79mwc1zs2y2y3jlzbpbkngdc635z74w";
+    };
+    phases = [ "installPhase" "patchPhase" ];
+    installPhase = ''
+      mkdir -p $out/bin
+      cp $src $out/bin/uhk-agent
+      chmod +x $out/bin/uhk-agent
+    '';
+  };
+
+  script = ''
+    #!${bash}/bin/bash
+
+    ${appimage-run}/bin/appimage-run ${uhk-agent-bin}/bin/uhk-agent
+  '';
+in
+stdenv.mkDerivation rec {
+  pname = "uhk-agent";
+  version = "1.5.16";
+  buildInputs = [
+    bash
+    uhk-agent-bin
+    appimage-run
+  ];
+
+  phases = [ "buildPhase" "installPhase" "patchPhase" ];
+
+  buildPhase = ''
+    echo "${script}" >> uhk-agent
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp uhk-agent $out/bin/uhk-agent
+    chmod +x $out/bin/uhk-agent
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77204bf11211..6ca81b848de9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4045,6 +4045,8 @@ with pkgs;
 
   usbsdmux = callPackage ../development/tools/misc/usbsdmux { };
 
+  uhk-agent = callPackage ../tools/misc/uhk-agent { };
+
   usbview = callPackage ../tools/misc/usbview { };
 
   uwuify = callPackage ../tools/misc/uwuify { };
