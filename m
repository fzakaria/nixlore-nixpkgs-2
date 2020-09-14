From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] chromium-extensions: allow custom installPhase
Date: Mon, 14 Sep 2020 22:51:11 +0000
Message-ID: <98014.patch.2da2c041e542@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014/commits/2da2c041e5428aed716072f13f4d608d3d8b9d07
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/chromium-extensions/build-chromium-extension.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/chromium-extensions/build-chromium-extension.nix b/pkgs/misc/chromium-extensions/build-chromium-extension.nix
index 4efb979a7d53..3d4ab3709c96 100644
--- a/pkgs/misc/chromium-extensions/build-chromium-extension.nix
+++ b/pkgs/misc/chromium-extensions/build-chromium-extension.nix
@@ -7,6 +7,7 @@
     unpackPhase ? "",
     configurePhase ? "",
     buildPhase ? "",
+    installPhase ? null,
     preInstall ? "",
     postInstall ? "",
     ...
@@ -16,7 +17,7 @@
 
       inherit configurePhase buildPhase preInstall postInstall;
 
-      installPhase = ''
+      installPhase = if installPhase != null then installPhase else ''
         runHook preInstall
 
         mkdir -p $out
