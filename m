From: "Andrey Golovizin" <ag@sologoc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.llfuse: fix tests with pytest 6
Date: Mon, 07 Dec 2020 20:25:43 +0000
Message-ID: <106279.patch.c3f66ec9d535@nixpkgs.nixlore.dev>
In-Reply-To: <106279@nixpkgs.nixlore.dev>
References: <106279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106279/commits/c3f66ec9d535cfe7575f63cd05d6cfbaee2df6e3
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llfuse/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
index 0480deb401c8..d82f35782c1c 100644
--- a/pkgs/development/python-modules/llfuse/default.nix
+++ b/pkgs/development/python-modules/llfuse/default.nix
@@ -15,6 +15,14 @@ buildPythonPackage rec {
     sha256 = "1g2cdhdqrb6m7655qp61pn61pwj1ql61cdzhr2jvl3w4i8877ddr";
   };
 
+  patches = [
+    # fix tests with pytest 6
+    (fetchpatch {
+      url = "https://github.com/python-llfuse/python-llfuse/commit/1ed8b280d2544eedf8bf209761bef0d2519edd17.diff";
+      sha256 = "0wailfrr1i0n2m9ylwpr00jh79s7z3l36w7x19jx1x4djcz2hdps";
+    })
+  ];
+
   nativeBuildInputs = [ pkgconfig ];
   buildInputs =
     optionals stdenv.isLinux [ fuse ]
