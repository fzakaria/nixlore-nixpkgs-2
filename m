From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tart: init at 1.5.0
Date: Fri, 16 Jun 2023 05:16:01 +0000
Message-ID: <238044.patch.ce5528bc1b1b@nixpkgs.nixlore.dev>
In-Reply-To: <238044@nixpkgs.nixlore.dev>
References: <238044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238044/commits/ce5528bc1b1b3efb42f2f227844f266a614c012e
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/tart/default.nix | 35 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/tart/default.nix

diff --git a/pkgs/os-specific/darwin/tart/default.nix b/pkgs/os-specific/darwin/tart/default.nix
new file mode 100644
index 000000000000..52418ca33818
--- /dev/null
+++ b/pkgs/os-specific/darwin/tart/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenvNoCC
+, fetchzip
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "tart";
+  version = "1.5.0";
+
+  src = fetchzip {
+    url = "https://github.com/cirruslabs/${pname}/releases/download/${version}/${pname}.tar.gz";
+    sha256 = "sha256-TdpCeCTpVNoCGSJVvQ+cH+HBhS3dagofKKPj/wn3VlM=";
+    stripRoot = false;
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications $out/bin
+    cp -r tart.app $out/Applications
+    ln -s ../Applications/tart.app/Contents/MacOS/tart $out/bin/tart
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "macOS VMs on Apple Silicon to use in CI and other automations";
+    homepage = "https://github.com/cirruslabs/tart";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ dhess Enzime ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80f2008f8163..164b8e4e1440 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27873,6 +27873,8 @@ with pkgs;
     withoutInitTools = true;
   };
 
+  tart = callPackage ../os-specific/darwin/tart { };
+
   # FIXME: `tcp-wrapper' is actually not OS-specific.
   tcp_wrappers = callPackage ../os-specific/linux/tcp-wrappers { };
 
