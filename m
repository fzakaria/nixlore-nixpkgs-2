From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] element-web: remove the matrix-analytics-events hack
Date: Thu, 11 Aug 2022 17:36:27 +0000
Message-ID: <186133.patch.2e4158a4686c@nixpkgs.nixlore.dev>
In-Reply-To: <186133@nixpkgs.nixlore.dev>
References: <186133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186133/commits/2e4158a4686c67629a5ff2ca1c012bf7740281f6
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to be necessary anymore, element-desktop builds fine
without any changes to the lockfile.
---
 .../networking/instant-messengers/element/element-web.nix | 8 +-------
 .../networking/instant-messengers/element/update.sh       | 1 -
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
index 5dabe0436c80..5254c07223ee 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-web.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-web.nix
@@ -31,14 +31,8 @@ in stdenv.mkDerivation rec {
     sha256 = pinData.webSrcHash;
   };
 
-  # Remove the matrix-analytics-events dependency from the matrix-react-sdk
-  # dependencies list. It doesn't seem to be necessary since we already are
-  # installing it individually, and it causes issues with the offline mode.
-  yarnLock = (runCommand "${pname}-modified-lock" {} ''
-    sed '/matrix-analytics-events "github/d' ${src}/yarn.lock > "$out"
-  '');
   offlineCache = fetchYarnDeps {
-    inherit yarnLock;
+    yarnLock = src + "/yarn.lock";
     sha256 = pinData.webYarnHash;
   };
 
diff --git a/pkgs/applications/networking/instant-messengers/element/update.sh b/pkgs/applications/networking/instant-messengers/element/update.sh
index edeabe07afa6..976b6cb0ba8f 100755
--- a/pkgs/applications/networking/instant-messengers/element/update.sh
+++ b/pkgs/applications/networking/instant-messengers/element/update.sh
@@ -27,7 +27,6 @@ trap 'rm -rf "$web_tmpdir"' EXIT
 
 pushd $web_tmpdir
 wget "$web_src/yarn.lock"
-sed -i '/matrix-analytics-events "github/d' yarn.lock
 web_yarn_hash=$(prefetch-yarn-deps yarn.lock)
 popd
 
