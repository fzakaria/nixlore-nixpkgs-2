From: "Tad Fisher" <tadfisher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sed-opal-unlocker: init at 1.0.0
Date: Fri, 05 Jun 2020 00:48:15 +0000
Message-ID: <89518.patch.7dd83e5723a3@nixpkgs.nixlore.dev>
In-Reply-To: <89518@nixpkgs.nixlore.dev>
References: <89518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89518/commits/7dd83e5723a38fab8b7907ac2a03fc5e9c66ee54
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/sed-opal-unlocker/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/tools/security/sed-opal-unlocker/default.nix

diff --git a/pkgs/tools/security/sed-opal-unlocker/default.nix b/pkgs/tools/security/sed-opal-unlocker/default.nix
new file mode 100644
index 000000000000..d3b3e47c1d00
--- /dev/null
+++ b/pkgs/tools/security/sed-opal-unlocker/default.nix
@@ -0,0 +1,52 @@
+{ stdenv, fetchFromGitHub, runCommand, python3, libargon2 }:
+
+let
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "dex6";
+    repo = "sed-opal-unlocker";
+    rev = "v${version}";
+    sha256 = "0gr94jlw8d01a1bz2x6jhwim2hh4rijlj94x2fqxxhk22lbk61n2";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/dex6/sed-opal-unlocker";
+    description = "Micro-utility for unlocking TCG-OPAL encrypted disks";
+    license = licenses.asl20;
+    maintainers = [ maintainers.tadfisher ];
+    platforms = platforms.linux;
+  };
+
+  # Keep this separate as it's not needed to unlock a disk, just to
+  # generate a password hash. This keeps python3 out of the main closure,
+  # in case someone wants to embed this in an initramfs or PBA image.
+  sedutil-passhasher = stdenv.mkDerivation {
+    inherit version src;
+    name = "sedutil-passhasher";
+
+    buildInputs = [ libargon2 python3 ];
+
+    installPhase = ''
+      mkdir -p $out/bin
+      cp sedutil-passhasher.py $out/bin/sedutil-passhasher
+    '';
+  };
+
+  sed-opal-unlocker = stdenv.mkDerivation {
+    inherit version src;
+    name = "sed-opal-unlocker";
+
+    buildInputs = [ libargon2 ];
+
+    passthru = {
+      inherit sedutil-passhasher;
+    };
+
+    installPhase = ''
+      mkdir -p $out/bin
+      cp sed-opal-unlocker $out/bin
+    '';
+  };
+
+in sed-opal-unlocker
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a2e3a2cf4c9..c5617e514fe5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -914,6 +914,8 @@ in
 
   ecdsautils = callPackage ../tools/security/ecdsautils { };
 
+  sed-opal-unlocker = callPackage ../tools/security/sed-opal-unlocker { };
+
   sedutil = callPackage ../tools/security/sedutil { };
 
   elvish = callPackage ../shells/elvish { };
