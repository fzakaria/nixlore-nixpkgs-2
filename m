From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] guestfs-tools: install bash-completion scripts
Date: Mon, 10 Oct 2022 21:07:26 +0000
Message-ID: <195417.patch.960cc8f3f1b4@nixpkgs.nixlore.dev>
In-Reply-To: <195417@nixpkgs.nixlore.dev>
References: <195417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195417/commits/960cc8f3f1b4a71ca67d8a8d55ba6f0c9058ab8c
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/guestfs-tools/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
index d564cae9afd5..979dbc6dee86 100644
--- a/pkgs/tools/virtualization/guestfs-tools/default.nix
+++ b/pkgs/tools/virtualization/guestfs-tools/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchurl
+, bash-completion
 , bison
 , cdrkit
 , cpio
@@ -56,6 +57,7 @@ stdenv.mkDerivation rec {
   ]);
 
   buildInputs = [
+    bash-completion
     hivex
     jansson
     libguestfs-with-appliance
@@ -74,6 +76,10 @@ stdenv.mkDerivation rec {
     "LIBGUESTFS_PATH=${libguestfs-with-appliance}/lib/guestfs"
   ];
 
+  installFlags = [
+    "BASH_COMPLETIONS_DIR=${placeholder "out"}/share/bash-completion/completions"
+  ];
+
   enableParallelBuilding = true;
 
   postInstall = ''
