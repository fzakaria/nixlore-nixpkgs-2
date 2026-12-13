From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svelte-language-server: 0.18.8 -> 0.19.0
Date: Sun, 13 Dec 2026 12:00:24 +0000
Message-ID: <601814.patch.805b83940a6a@nixpkgs.nixlore.dev>
In-Reply-To: <601814@nixpkgs.nixlore.dev>
References: <601814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601814/commits/805b83940a6ac80e8e439be435fedcc1d3289243
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sveltejs/language-tools/releases/tag/svelte-language-server%400.19.0
Assisted-by: Pi (OpenAI GPT-6.3 Astra)
---
 .../sv/svelte-language-server/package.nix     | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sv/svelte-language-server/package.nix b/pkgs/by-name/sv/svelte-language-server/package.nix
index 41be56538766..54fb6be8dd94 100644
--- a/pkgs/by-name/sv/svelte-language-server/package.nix
+++ b/pkgs/by-name/sv/svelte-language-server/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "svelte-language-server";
-  version = "0.18.8";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "sveltejs";
     repo = "language-tools";
     tag = "svelte-language-server@${finalAttrs.version}";
-    hash = "sha256-acqwp1WZ//ydZnA8tIn3e0upLsd8pkiGM2bKREUobsI=";
+    hash = "sha256-8u6gmWLXOCCG1VJ8ywtnFEzBKr5xvzIlktFy9GFFjyw=";
   };
 
   pnpmWorkspaces = [ "svelte-language-server..." ];
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-/sEHGim4bSlg77qUeOFAPbTjH88gncTXuMcJBABLwdM=";
+    hash = "sha256-NhtLRDoUWsKMpb7nVun4blGkbWfMOzOe/c8hdzobAdM=";
   };
 
   nativeBuildInputs = [
@@ -56,7 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     rm -rf node_modules packages/*/node_modules
-    pnpm install --filter=svelte-language-server... --prod --frozen-lockfile --offline --force --ignore-scripts
+
+    pnpm install --filter=svelte-language-server... --prod --frozen-lockfile --offline \
+      --force --ignore-scripts --config.public-hoist-pattern=svelte
+
     mkdir -p $out/lib/node_modules/svelte-language-server/
     mkdir -p $out/bin
 
@@ -69,6 +72,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    node -e "require('$out/lib/node_modules/svelte-language-server/packages/language-server')"
+
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--use-github-releases"
