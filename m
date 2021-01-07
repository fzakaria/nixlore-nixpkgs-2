From: "Artur Taranchiev" <ewok@ewok.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enpass: fix for KDE
Date: Thu, 07 Jan 2021 20:12:41 +0000
Message-ID: <108713.patch.3939b8132f5f@nixpkgs.nixlore.dev>
In-Reply-To: <108713@nixpkgs.nixlore.dev>
References: <108713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108713/commits/3939b8132f5fb954a34934dc3b950bc8a9025335
X-GitHub-Login: ewok-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/enpass/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
index be2e5b06246d..da4da9b65313 100644
--- a/pkgs/tools/security/enpass/default.nix
+++ b/pkgs/tools/security/enpass/default.nix
@@ -79,7 +79,9 @@ let
       # lsof must be in PATH for proper operation
       wrapProgram $out/bin/Enpass \
         --set LD_LIBRARY_PATH "${libPath}" \
-        --prefix PATH : ${lsof}/bin
+        --prefix PATH : ${lsof}/bin \
+        --unset QML2_IMPORT_PATH \
+        --unset QT_PLUGIN_PATH
     '';
   };
   updater = {
