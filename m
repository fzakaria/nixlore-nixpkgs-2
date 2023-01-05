From: "Illia Shestakov" <illia@ishestakov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctpv: init at 1.0
Date: Thu, 05 Jan 2023 12:12:50 +0000
Message-ID: <209152.patch.a9583bffa375@nixpkgs.nixlore.dev>
In-Reply-To: <209152@nixpkgs.nixlore.dev>
References: <209152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209152/commits/a9583bffa375f693b875874d8916170fb4cd14fe
X-GitHub-Login: snglth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ctpv/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/misc/ctpv/default.nix

diff --git a/pkgs/tools/misc/ctpv/default.nix b/pkgs/tools/misc/ctpv/default.nix
new file mode 100644
index 000000000000..7a9b5ddf0a3e
--- /dev/null
+++ b/pkgs/tools/misc/ctpv/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchurl, file, openssl, imagemagick }:
+
+stdenv.mkDerivation rec {
+  pname = "ctpv";
+  version = "1.0";
+
+  src = fetchurl {
+    url = "https://github.com/NikitaIvanovV/${pname}/archive/refs/tags/v${version}.tar.gz";
+    sha256 = "0kgrxdi3l2lf4bq9nmp7c7kwd8zbzdc0rq5jvypsm7a3yw0vn4fs";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ctpv $out/bin/ctpv
+  '';
+
+  buildInputs = [ file openssl imagemagick ];
+
+  meta = with lib; {
+    homepage = "https://github.com/NikitaIvanovV/ctpv";
+    description = "A previewer utility for terminals";
+
+    license = licenses.mit;
+
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ snglth ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9df56d2890b7..2501a0562349 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38447,4 +38447,6 @@ with pkgs;
   alsa-scarlett-gui = callPackage ../applications/audio/alsa-scarlett-gui { };
 
   tuner = callPackage ../applications/audio/tuner { };
+
+  ctpv = callPackage ../tools/misc/ctpv { };
 }
