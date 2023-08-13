From: "Yuchen Guo" <yguo@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sn: init at 0.3.8
Date: Sun, 13 Aug 2023 20:54:20 +0000
Message-ID: <248971.patch.ad44a20b0014@nixpkgs.nixlore.dev>
In-Reply-To: <248971@nixpkgs.nixlore.dev>
References: <248971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248971/commits/ad44a20b00145ee5830dccdf3c0faa6f38d35af2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yuchen Guo <yguo@posteo.net>
---
 pkgs/servers/news/sn/default.nix | 34 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/servers/news/sn/default.nix

diff --git a/pkgs/servers/news/sn/default.nix b/pkgs/servers/news/sn/default.nix
new file mode 100644
index 000000000000..ec5c9511261b
--- /dev/null
+++ b/pkgs/servers/news/sn/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchurl
+, ucspi-tcp
+, zlib
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sn";
+  version = "0.3.8";
+
+  src = fetchurl {
+    url = "https://www.ibiblio.org/pub/Linux/system/news/transport/sn-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-jOfHfVh4FJk8on1bvyu4sq0TERmVthE9yRdIRZbb3fA=";
+  };
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace  '/usr/local' '${placeholder "out"}'
+  '';
+  buildInputs = [
+    ucspi-tcp
+    zlib
+  ];
+
+  preInstall = ''
+    mkdir -p $out/sbin $out/man/man8
+  '';
+  meta = {
+    homepage = "https://patrik.iki.fi/sn/";
+    description = "A small news system for small sites";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.ne9z ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ba26b924f42..04a12004ea75 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26635,6 +26635,8 @@ with pkgs;
 
   quark = callPackage ../servers/http/quark { };
 
+  sn = callPackage ../servers/news/sn { };
+
   soft-serve = callPackage ../servers/soft-serve { };
 
   sympa = callPackage ../servers/mail/sympa { };
