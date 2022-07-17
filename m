From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/74] openxr-loader: fix path in pkg-config file
Date: Sun, 17 Jul 2022 18:47:51 +0000
Message-ID: <181875.patch.cb3a81d16cfd@nixpkgs.nixlore.dev>
In-Reply-To: <181875@nixpkgs.nixlore.dev>
References: <181875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181875/commits/cb3a81d16cfde6cddf3db3834440b7aee82a847d
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openxr-loader/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/openxr-loader/default.nix b/pkgs/development/libraries/openxr-loader/default.nix
index 51f86ef38604..6731fb716fe7 100644
--- a/pkgs/development/libraries/openxr-loader/default.nix
+++ b/pkgs/development/libraries/openxr-loader/default.nix
@@ -18,6 +18,12 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" "layers" ];
 
+  # https://github.com/KhronosGroup/OpenXR-SDK-Source/issues/305
+  postPatch = ''
+    substituteInPlace src/loader/openxr.pc.in \
+      --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
+  '';
+
   postInstall = ''
     mkdir -p "$layers/share"
     mv "$out/share/openxr" "$layers/share"
