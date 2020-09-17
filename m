From: "mlvzk" <mlvzk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discocss: init at 0.1.0
Date: Thu, 17 Sep 2020 22:55:44 +0000
Message-ID: <98183.patch.9560e5d1aa95@nixpkgs.nixlore.dev>
In-Reply-To: <98183@nixpkgs.nixlore.dev>
References: <98183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98183/commits/9560e5d1aa95dc4282918f17aaf2eb8587bce2d9
X-GitHub-Login: mlvzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/discocss/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/misc/discocss/default.nix

diff --git a/pkgs/tools/misc/discocss/default.nix b/pkgs/tools/misc/discocss/default.nix
new file mode 100644
index 000000000000..43214c866302
--- /dev/null
+++ b/pkgs/tools/misc/discocss/default.nix
@@ -0,0 +1,27 @@
+{ stdenvNoCC, lib, fetchFromGitHub }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "discocss";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mlvzk";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1818jca3sw2ngw1n488q82w5rakx4cxgknnkmsaa0sz4h8gldfy8";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -m755 -D ./discocss $out/bin/discocss
+  '';
+
+  meta = with lib; {
+    description = "A tiny Discord css-injector";
+    homepage = "https://github.com/mlvzk/discocss";
+    license = licenses.mpl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ mlvzk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35bfbcbdc736..b7c2317d2f1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1806,6 +1806,8 @@ in
 
   discount = callPackage ../tools/text/discount { };
 
+  discocss = callPackage ../tools/misc/discocss { };
+
   disk-filltest = callPackage ../tools/system/disk-filltest { };
 
   diskscan = callPackage ../tools/misc/diskscan { };
