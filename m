From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libsForQt5.qgnomeplatform: Fix build with qt515
Date: Tue, 03 Nov 2020 07:16:54 +0000
Message-ID: <102594.patch.00508b2415c3@nixpkgs.nixlore.dev>
In-Reply-To: <102594@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594/commits/00508b2415c36b0eca06c2a900c62e5ea4dbaa92
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qgnomeplatform/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qgnomeplatform/default.nix b/pkgs/development/libraries/qgnomeplatform/default.nix
index e3bb938f5f8f..4d65c127004e 100644
--- a/pkgs/development/libraries/qgnomeplatform/default.nix
+++ b/pkgs/development/libraries/qgnomeplatform/default.nix
@@ -1,6 +1,7 @@
 { mkDerivation
 , lib
 , fetchFromGitHub
+, fetchpatch
 , nix-update-script
 , pkg-config
 , gtk3
@@ -30,6 +31,11 @@ mkDerivation rec {
       src = ./hardcode-gsettings.patch;
       gds_gsettings_path = glib.getSchemaPath gsettings-desktop-schemas;
     })
+  ] ++ lib.optionals (lib.versionAtLeast qtbase.version "5.15") [
+    (fetchpatch {
+      url = "https://github.com/FedoraQt/QGnomePlatform/commit/c835c9e80cfadd62e01f16591721d2103d28a212.diff";
+      sha256 = "Kcj9w+XorfHd47LYDMTINoStvZbu4MjvSumi3TJu/Vw=";
+    })
   ];
 
   nativeBuildInputs = [
