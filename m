From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semgrep: init at 0.73.0
Date: Fri, 15 Oct 2021 13:04:43 +0000
Message-ID: <141763.patch.7786defb2f1b@nixpkgs.nixlore.dev>
In-Reply-To: <141763@nixpkgs.nixlore.dev>
References: <141763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141763/commits/7786defb2f1bec72950bede432928bc84981aafc
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just grabbing the binary release for x86 linux for now, because
the packaging story from returntocorp is confusing.
---
 pkgs/development/tools/semgrep/default.nix | 29 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/tools/semgrep/default.nix

diff --git a/pkgs/development/tools/semgrep/default.nix b/pkgs/development/tools/semgrep/default.nix
new file mode 100644
index 000000000000..5f6d9a8e52f2
--- /dev/null
+++ b/pkgs/development/tools/semgrep/default.nix
@@ -0,0 +1,29 @@
+{ lib, fetchzip, stdenvNoCC }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "semgrep";
+  version = "0.73.0";
+
+  src = fetchzip {
+    url = "https://github.com/returntocorp/semgrep/releases/download/v${version}/semgrep-v${version}-ubuntu-16.04.tgz";
+    sha256 = "sha256-pdl5wqFtOW7TP/TQfj0yjtw+EkfOBGQvPOTBSuSGl0E=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp * $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Lightweight static analysis for many languages";
+    homepage = "https://semgrep.dev";
+    license = licenses.lgpl21Only;
+    mainProgram = "semgrep-core";
+    maintainers = with maintainers; [ ambroisie ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b19c0e62ca19..60d0d2439274 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9149,6 +9149,8 @@ with pkgs;
 
   seexpr = callPackage ../development/compilers/seexpr { };
 
+  semgrep = callPackage ../development/tools/semgrep { };
+
   setroot = callPackage  ../tools/X11/setroot { };
 
   setserial = callPackage ../tools/system/setserial { };
