From: "Artem Leshchev" <matshch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdepim-runtime: construct SASL_PATH using lib.makeSearchPath
Date: Sun, 12 Jun 2022 14:25:34 +0000
Message-ID: <177410.patch.2ce44bee92bb@nixpkgs.nixlore.dev>
In-Reply-To: <177410@nixpkgs.nixlore.dev>
References: <177410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177410/commits/2ce44bee92bbbdb206df55c17f857c7bd533d057
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/kde/kdepim-runtime/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kdepim-runtime/default.nix b/pkgs/applications/kde/kdepim-runtime/default.nix
index 22d004d29b62..b73e5a1800b0 100644
--- a/pkgs/applications/kde/kdepim-runtime/default.nix
+++ b/pkgs/applications/kde/kdepim-runtime/default.nix
@@ -24,6 +24,6 @@ mkDerivation {
     qca-qt5 qtkeychain qtnetworkauth qtspeech qtxmlpatterns
   ];
   qtWrapperArgs = [
-    "--prefix SASL_PATH : ${cyrus_sasl}/lib/sasl2:${libkgapi}/lib/sasl2"
+    "--prefix SASL_PATH : ${lib.makeSearchPath "lib/sasl2" [ cyrus_sasl libkgapi ]}"
   ];
 }
