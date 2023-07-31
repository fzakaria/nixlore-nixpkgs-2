From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgudev: fix cross
Date: Mon, 31 Jul 2023 14:19:36 +0000
Message-ID: <246362.patch.89ed15464cdd@nixpkgs.nixlore.dev>
In-Reply-To: <246362@nixpkgs.nixlore.dev>
References: <246362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246362/commits/89ed15464cdd0b21ed0bfd87f86be5e5256843fa
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgudev/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
index 845caf57caa9..5098bd9f65ca 100644
--- a/pkgs/development/libraries/libgudev/default.nix
+++ b/pkgs/development/libraries/libgudev/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  mesonFlags = lib.optional (!finalAttrs.finalPackage.doCheck) "-Dtests=disabled";
 
   passthru = {
     updateScript = gnome.updateScript {
