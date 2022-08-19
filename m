From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kate: fix substitute desktop path
Date: Fri, 19 Aug 2022 13:58:25 +0000
Message-ID: <187453.patch.6988965356b9@nixpkgs.nixlore.dev>
In-Reply-To: <187453@nixpkgs.nixlore.dev>
References: <187453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187453/commits/6988965356b92c2ad698f2ff613c56677ccab9d2
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kate.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/kde/kate.nix b/pkgs/applications/kde/kate.nix
index 713d7dbe830c..c2ce303e3b5f 100644
--- a/pkgs/applications/kde/kate.nix
+++ b/pkgs/applications/kde/kate.nix
@@ -20,9 +20,9 @@ mkDerivation {
   # kwrite defaults for anything considered text/plain. Resetting to
   # 1, which is the default.
   postPatch = ''
-    substituteInPlace kate/data/org.kde.kate.desktop \
+    substituteInPlace apps/kate/data/org.kde.kate.desktop \
       --replace InitialPreference=9 InitialPreference=1
-    substituteInPlace kwrite/data/org.kde.kwrite.desktop \
+    substituteInPlace apps/kwrite/data/org.kde.kwrite.desktop \
       --replace InitialPreference=8 InitialPreference=1
   '';
 
