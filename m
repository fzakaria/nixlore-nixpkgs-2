From: =?utf-8?q?Hl=C3=B6=C3=B0ver_Sigur=C3=B0sson?= <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update pkgs/tools/typesetting/lowdown/default.nix
Date: Sun, 30 May 2021 23:14:59 +0000
Message-ID: <125004.patch.db89e667afcc@nixpkgs.nixlore.dev>
In-Reply-To: <125004@nixpkgs.nixlore.dev>
References: <125004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125004/commits/db89e667afcca79a329afd3a71b22a7177014124
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/tools/typesetting/lowdown/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index e7280f06529e..257f02e0dd3a 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -34,7 +34,12 @@ stdenv.mkDerivation rec {
   patches = lib.optional (!stdenv.hostPlatform.isStatic) ./shared.patch;
 
   doInstallCheck = stdenv.hostPlatform == stdenv.buildPlatform;
-  installCheckPhase = "echo '# TEST' > test.md; $out/bin/lowdown test.md";
+  installCheckPhase = ''
+    runHook preInstallCheck
+    echo '# TEST' > test.md
+    lowdown test.md
+    runHook postInstallCheck
+  '';
 
   doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
   checkTarget = "regress";
