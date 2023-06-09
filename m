From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] baserow-frontend: try to use fixup-yarn-lock from prefetch-yarn-deps
Date: Fri, 09 Jun 2023 16:33:03 +0000
Message-ID: <236877.patch.26c52f0dc7a3@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/26c52f0dc7a3f9c3d139ca23941b34b66324d505
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/baserow/frontend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/baserow/frontend.nix b/pkgs/servers/baserow/frontend.nix
index d711f2524c38..8419d37fc186 100644
--- a/pkgs/servers/baserow/frontend.nix
+++ b/pkgs/servers/baserow/frontend.nix
@@ -4,7 +4,7 @@
 , fetchFromGitHub
 , python3
 , fetchYarnDeps
-, fixup_yarn_lock
+, prefetch-yarn-deps
 , pkg-config
 , libsass
 , nodejs_18
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     export HOME=$PWD
 
     cd web-frontend
-    fixup_yarn_lock yarn.lock
+    fixup-yarn-lock yarn.lock
     yarn config --offline set yarn-offline-mirror $offlineCache
     yarn install --offline --frozen-lockfile --ignore-scripts
     patchShebangs node_modules
