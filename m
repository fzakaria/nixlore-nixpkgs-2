From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openxray: Simplify wrapping
Date: Wed, 19 Jul 2023 22:58:34 +0000
Message-ID: <244426.patch.47c638264b9e@nixpkgs.nixlore.dev>
In-Reply-To: <244426@nixpkgs.nixlore.dev>
References: <244426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244426/commits/47c638264b9e7564853cf1998128b3b2eb63013b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openxray/default.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
index 1dbb1a7bf6f4..c7f4e0197a8e 100644
--- a/pkgs/games/openxray/default.nix
+++ b/pkgs/games/openxray/default.nix
@@ -52,20 +52,17 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeBuildType = "RelWithDebInfo";
   dontStrip = true;
 
-  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
-    # Needed because of dlopen module loading code
-    "--prefix LD_LIBRARY_PATH : $out/lib"
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Because we work around https://github.com/OpenXRay/xray-16/issues/1224 by using GCC,
-    # we need a followup workaround for Darwin locale stuff when using GCC:
-    # runtime error: locale::facet::_S_create_c_locale name not valid
-    "--run 'export LC_ALL=C'"
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/xr_3da ${toString finalAttrs.makeWrapperArgs}
+  # Because we work around https://github.com/OpenXRay/xray-16/issues/1224 by using GCC,
+  # we need a followup workaround for Darwin locale stuff when using GCC:
+  # runtime error: locale::facet::_S_create_c_locale name not valid
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    wrapProgram $out/bin/xr_3da \
+      --run 'export LC_ALL=C'
   '';
 
+  # dlopens its own libraries, relies on rpath not having its prefix stripped
+  dontPatchELF = true;
+
   passthru.updateScript = gitUpdater { };
 
   meta = with lib; {
