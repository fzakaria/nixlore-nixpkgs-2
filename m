From: =?utf-8?q?Anders_Christiansen_S=C3=B8rby?= <anders@sorby.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tikv: init at 6.3.0
Date: Mon, 10 Oct 2022 06:37:24 +0000
Message-ID: <195328.patch.20466aa80c43@nixpkgs.nixlore.dev>
In-Reply-To: <195328@nixpkgs.nixlore.dev>
References: <195328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195328/commits/20466aa80c43f82838c9a70547ae6acf82b2647c
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/tikv/default.nix           | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/tools/database/tikv/default.nix

diff --git a/pkgs/development/tools/database/tikv/default.nix b/pkgs/development/tools/database/tikv/default.nix
new file mode 100644
index 000000000000..b1a901841d41
--- /dev/null
+++ b/pkgs/development/tools/database/tikv/default.nix
@@ -0,0 +1,53 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, rustPlatform
+, rustfmt
+, protobuf
+}:
+let
+  version = "6.3.0";
+  src = fetchFromGitHub {
+    owner = "tikv";
+    repo = "tikv";
+    rev = "f9ae84f772c522dea7d57dceedba801db3a2103c";
+    sha256 = "sha256-zDcvnblPOq+WK3d7UnA4id/3DriFAj+3sh3zjqFercw=";
+  };
+
+  meta = with lib; {
+    description = "Distributed transactional key-value database, originally created to complement TiDB";
+    homepage = "https://github.com/tikv/tikv";
+    license = licenses.asl20;
+    maintainers = with maintainers; [  ];
+    platforms = platforms.unix;
+  };
+in
+{
+  tikv-server = rustPlatform.buildRustPackage {
+    pname = "tikv-server";
+    inherit version src;
+
+    cargoSha256 = "sha256-HqaYcbGfPiUwbCaGB6+388NZr/aBr0QIXiO0oRz/Dlg=";
+
+    buildAndTestSubdir = "server";
+
+    PROTOC = "${protobuf}/bin/protoc";
+
+    nativeBuildInputs = [ rustfmt rustPlatform.bindgenHook ];
+    
+    doCheck = false;
+  };
+  tikv-client = rustPlatform.buildRustPackage {
+    pname = "tikv-ctl";
+      
+    inherit version src;
+
+    cargoSha256 = "sha256-pxan6W/CEsOxv8DbbytEBuIqxWn/C4qT4ze/RnvESOM=";
+
+    PROTOC = "${protobuf}/bin/protoc";
+
+    nativeBuildInputs = [ rustfmt rustPlatform.bindgenHook ];
+
+    # buildAndTestSubdir = "client";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 422aee796215..b86f539441a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22201,6 +22201,10 @@ with pkgs;
   tk-8_6 = callPackage ../development/libraries/tk/8.6.nix { };
   tk-8_5 = callPackage ../development/libraries/tk/8.5.nix { tcl = tcl-8_5; };
 
+  inherit (callPackage ../development/tools/database/tikv { })
+    tikv-server
+    tikv-client;
+
   tkrzw = callPackage ../development/libraries/tkrzw { };
 
   tl-expected = callPackage ../development/libraries/tl-expected { };
