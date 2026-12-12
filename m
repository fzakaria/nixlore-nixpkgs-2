From: "Johannes Kleine" <linux@cj-k.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marktext: 0.19.1 -> 0.24.0
Date: Sat, 12 Dec 2026 19:17:54 +0000
Message-ID: <601488.patch.a6e75a0cbdf3@nixpkgs.nixlore.dev>
In-Reply-To: <601488@nixpkgs.nixlore.dev>
References: <601488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601488/commits/a6e75a0cbdf3864144427e057c70960459bffe1e
X-GitHub-Login: JohannesKleine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marktext/package.nix | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
index 38c566cafa79..c4a1bfbdef9d 100644
--- a/pkgs/by-name/ma/marktext/package.nix
+++ b/pkgs/by-name/ma/marktext/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "marktext";
-  version = "0.19.1";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "marktext";
     repo = "marktext";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i1CjwRndcDUNpoMUPZ9U2TI/OsSX/WH8zXgEMHy338k=";
+    hash = "sha256-yosFNzf0PUUWejLftYw2bxohp94rn4Oi0edZO+6kDmw=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     fetcherVersion = 4;
     pnpmInstallFlags = [ "--no-frozen-lockfile" ];
-    hash = "sha256-PNFWviNG77Bfs0R08jCUDVQ/1O/1Q82iLWK+2tYLHg0=";
+    hash = "sha256-fJuUqWK6G3zOnXFwIgBmyT+CiEHXSUNAJndNu9zovSw=";
   };
 
   nativeBuildInputs = [
@@ -63,15 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
-  # Patch i18n.ts before building
-  postPatch = ''
-    # Fix static/locales folder location
-    substituteInPlace packages/desktop/src/common/i18n.ts \
-      --replace-fail \
-        "process.resourcesPath, 'static', 'locales'" \
-        "__dirname, '..', '..', 'static', 'locales'"
-  '';
-
   buildPhase = ''
     runHook preBuild
 
@@ -86,11 +77,15 @@ stdenv.mkDerivation (finalAttrs: {
     # Rebuild native modules
     pnpm exec electron-rebuild -f --module-dir packages/desktop
 
+    # Copy electronDist to a writable directory so electron-builder can modify the binary
+    cp -r ${electron.dist} "$PWD/electron-dist"
+    chmod -R u+w "$PWD/electron-dist"
+
     pnpm exec electron-builder \
       --dir \
       --projectDir packages/desktop \
       --config electron-builder.yml \
-      -c.electronDist=${electron.dist} \
+      -c.electronDist="$PWD/electron-dist" \
       -c.electronVersion=${electron.version}
 
     # Inject static folder into the asar
