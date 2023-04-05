From: "TheMaxus" <20463651+TheMaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sblg: init at 0.5.11
Date: Wed, 05 Apr 2023 09:50:22 +0000
Message-ID: <224803.patch.9aebb8e9af9b@nixpkgs.nixlore.dev>
In-Reply-To: <224803@nixpkgs.nixlore.dev>
References: <224803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224803/commits/9aebb8e9af9b7eed5e4782f68991e09207922187
X-GitHub-Login: TheMaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sblg/default.nix | 33 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/misc/sblg/default.nix

diff --git a/pkgs/applications/misc/sblg/default.nix b/pkgs/applications/misc/sblg/default.nix
new file mode 100644
index 000000000000..ec258b0b9a59
--- /dev/null
+++ b/pkgs/applications/misc/sblg/default.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchurl, expat }:
+
+stdenv.mkDerivation rec {
+  pname = "sblg";
+  version = "0.5.11";
+
+  outputs = [ "out" "dev" "man" ];
+
+  src = fetchurl {
+    url = "https://kristaps.bsd.lv/sblg/snapshots/sblg.tar.gz";
+    sha512 = "2741ce27172d702b2f0165d2fe796896fbc2a08b838e486aa61b9ccfe629ba0a09d5e1e9bbea168425c592bb39ae1cc073e0259772009bad5c7186f64558c93c";
+  };
+
+  buildInputs = [ expat ];
+
+  configurePhase = ''
+    ./configure PREFIX=''${!outputDev} \
+                BINDIR=''${!outputBin}/bin \
+                MANDIR=''${!outputMan}/share/man
+  '';
+
+  installTarget = "install";
+
+  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
+  checkTarget = "regress";
+
+  meta = with lib; {
+    homepage = "https://kristaps.bsd.lv/sblg/";
+    description = "Static blog utility";
+    license = licenses.isc;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbc9d709ada4..f184a7baab49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11928,6 +11928,8 @@ with pkgs;
 
   sasview = libsForQt5.callPackage ../applications/science/misc/sasview { };
 
+  sblg = callPackage ../applications/misc/sblg { };
+
   scanbd = callPackage ../tools/graphics/scanbd { };
 
   scdl = callPackage ../tools/misc/scdl { };
