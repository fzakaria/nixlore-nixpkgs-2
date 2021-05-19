From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uade: init at 2.13
Date: Wed, 19 May 2021 20:31:05 +0000
Message-ID: <123723.patch.8a86b7c24567@nixpkgs.nixlore.dev>
In-Reply-To: <123723@nixpkgs.nixlore.dev>
References: <123723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123723/commits/8a86b7c245676b10b2105c05ba8b651d770cceb1
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/uade/default.nix | 28 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/audio/uade/default.nix

diff --git a/pkgs/applications/audio/uade/default.nix b/pkgs/applications/audio/uade/default.nix
new file mode 100644
index 000000000000..65da7cf90353
--- /dev/null
+++ b/pkgs/applications/audio/uade/default.nix
@@ -0,0 +1,28 @@
+{lib, stdenv, fetchurl, pkg-config, which, libao}:
+
+stdenv.mkDerivation {
+  name = "uade-2.13";
+  src = fetchurl {
+    url = "http://zakalwe.fi/uade/uade2/uade-2.13.tar.bz2";
+    sha256 = "04nn5li7xy4g5ysyjjngmv5d3ibxppkbb86m10vrvadzxdd4w69v";
+  };
+
+  buildInputs = [ pkg-config which libao ];
+
+  preBuild = ''
+    # Force not using -Wformat to become an error
+    sed -i -e "s|-Wno-format|-Wno-format -Wno-error=format-security|g" src/Makefile
+
+    # Fix warnings are errors problem related to the missing return types of freopen and fscanf
+    sed -i -e 's|freopen ("cpuemu.c|(void)!freopen ("cpuemu.c|' \
+      -e 's|fscanf (file, "Total|(void)!fscanf (file, "Total|' src/gencpu.c
+  '';
+
+  meta = with lib; {
+    description = "UADE plays old Amiga tunes through UAE emulation and cloned m68k-assembler Eagleplayer API";
+    homepage = "http://zakalwe.fi/uade/";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ sander ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39f0ca4478e4..f47e48b93a5f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9178,6 +9178,8 @@ in
 
   ua = callPackage ../tools/networking/ua { };
 
+  uade = callPackage ../applications/audio/uade { };
+
   ubidump = python3Packages.callPackage ../tools/filesystems/ubidump { };
 
   ubridge = callPackage ../tools/networking/ubridge { };
