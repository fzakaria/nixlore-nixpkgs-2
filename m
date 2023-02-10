From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lsp-plugins: provide stable shared library names
Date: Fri, 10 Feb 2023 20:54:54 +0000
Message-ID: <215727.patch.f155c3335bfd@nixpkgs.nixlore.dev>
In-Reply-To: <215727@nixpkgs.nixlore.dev>
References: <215727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215727/commits/f155c3335bfd9464e196488a3c65472322a67be4
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/lsp-plugins/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
index b4fc79604282..5f2dfe28b7b0 100644
--- a/pkgs/applications/audio/lsp-plugins/default.nix
+++ b/pkgs/applications/audio/lsp-plugins/default.nix
@@ -29,6 +29,15 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # Provide stable shared library names
+  # https://github.com/sadko4u/lsp-plugins/issues/301
+  postInstall = ''
+    find $out -name '*-${version}${stdenv.hostPlatform.extensions.sharedLibrary}' -print0 | while read -d $'\0' file ; do
+      basename="$(basename $file)"
+      ln -sr "$file" "$(dirname $file)/''${basename/-${version}/}"
+    done
+  '';
+
   meta = with lib;
     { description = "Collection of open-source audio plugins";
       longDescription = ''
