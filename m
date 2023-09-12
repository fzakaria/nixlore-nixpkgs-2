From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] missed a file
Date: Tue, 12 Sep 2023 18:29:15 +0000
Message-ID: <254801.patch.7e6342d2c61f@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/7e6342d2c61fa5c5ad486d85b4fa2cd151b22422
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/utils.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/utils.nix

diff --git a/pkgs/os-specific/bsd/freebsd/utils.nix b/pkgs/os-specific/bsd/freebsd/utils.nix
new file mode 100644
index 000000000000..fa619e5927e8
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/utils.nix
@@ -0,0 +1,18 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  pname = "utils";
+  path = "bin";
+  extraPaths = ["sbin" "usr.bin" "usr.sbin"];
+
+  postBuild = ''
+    make -C $BSDSRCDIR/sbin $makeFlags
+    make -C $BSDSRCDIR/usr.bin $makeFlags
+    make -C $BSDSRCDIR/usr.sbin $makeFlags
+  '';
+
+  postInstall = ''
+    make -C $BSDSRCDIR/sbin $makeFlags install
+    make -C $BSDSRCDIR/usr.bin $makeFlags install
+    make -C $BSDSRCDIR/usr.sbin $makeFlags install
+  '';
+}
