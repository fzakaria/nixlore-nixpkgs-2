From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] noriskclient-launcher-unwrapped: 0.6.31 -> 0.6.32
Date: Sun, 13 Dec 2026 17:35:06 +0000
Message-ID: <601942.patch.5a0e70243c7c@nixpkgs.nixlore.dev>
In-Reply-To: <601942@nixpkgs.nixlore.dev>
References: <601942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601942/commits/5a0e70243c7c3714601a46f5f484c57dc21214f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 6902ed0e52b55cf25f932d7053c06107766d1e2c)
---
 .../no/noriskclient-launcher-unwrapped/package.nix     | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
index 57e1922a08a6..13260ed5267a 100644
--- a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
@@ -1,4 +1,5 @@
 {
+  alsa-lib,
   cargo-tauri,
   desktop-file-utils,
   fetchFromGitHub,
@@ -19,18 +20,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "noriskclient-launcher-unwrapped";
-  version = "0.6.31";
+  version = "0.6.32";
 
   src = fetchFromGitHub {
     owner = "NoRiskClient";
     repo = "noriskclient-launcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nT7pShX4EO6n/RMbE8LRDAWLzLQzGf/9N3EoSNwHSTc=";
+    hash = "sha256-pz8hFafP1DwgivA+wD8uyCV/W+RoKGfalTzii6m140o=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-qXAorelPZzL4nqY3of54Mna69J8aULOVLc0vMkd7vfU=";
+    hash = "sha256-I5DKzbeVFWgqpVbWcSN1rLdc8Z9L4KpTMFHhhQA52Tk=";
   };
 
   patches = [
@@ -46,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
   '';
 
-  cargoHash = "sha256-/5WBWzz8PQb5HMJsaybpbeoMUjAomlgivoIsLHxxJ2A=";
+  cargoHash = "sha256-fKs1SoFTxQlRzmBAukVucsNWgehkseFF0m+mYtsI75U=";
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
@@ -60,6 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    alsa-lib
     glib
     gtk3
     libayatana-appindicator
