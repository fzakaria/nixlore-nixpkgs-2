From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: define common hooks variables
Date: Fri, 10 Dec 2021 15:35:32 +0000
Message-ID: <150080.patch.2b53adf56b0a@nixpkgs.nixlore.dev>
In-Reply-To: <150080@nixpkgs.nixlore.dev>
References: <150080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150080/commits/2b53adf56b0a61db6dd716bb74add34ff03a9709
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 2951813c0f71..5d8e98aa2c5a 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -295,6 +295,14 @@ if [ -z "${SHELL:-}" ]; then echo "SHELL not set"; exit 1; fi
 BASH="$SHELL"
 export CONFIG_SHELL="$SHELL"
 
+# those variables are declared here, since where and if they are used varies
+# shellcheck disable=SC2034
+declare -a failureHooks addInputsHooks userHooks unpackCmdHooks fixupOutputHooks
+declare -a preHooks prePatchHooks preUnpackHooks preConfigureHooks preBuildHooks preInstallHooks preInstallCheckHooks preCheckHooks preFixupHooks preDistHooks
+declare -a postHooks postPathHooks postUnpackHooks postConfigureHooks postBuildHooks postInstallHooks postInstallCheckHooks postCheckHooks postFixupHooks postDistHooks
+declare failureHook addInputsHook userHook unpackCmdHook fixupOutputHook
+declare preHook prePatch preUnpack preConfigure preBuild preInstall preInstallCheck preCheck preFixup preDist
+declare postHook postPatch postUnpack postConfigure postBuild postInstall postInstallCheck postCheck postFixup postDist
 
 # Execute the pre-hook.
 if [ -z "${shell:-}" ]; then export shell="$SHELL"; fi
@@ -333,10 +341,6 @@ declare -a pkgTargetHookVars=(envTargetTargetHook)
 
 declare -a pkgHookVarVars=(pkgBuildHookVars pkgHostHookVars pkgTargetHookVars)
 
-# those variables are declared here, since where and if they are used varies
-# shellcheck disable=SC2034
-declare -a preFixupHooks fixupOutputHooks preConfigureHooks postFixupHooks postUnpackHooks unpackCmdHooks
-
 # Add env hooks for all sorts of deps with the specified host offset.
 addEnvHooks() {
     local depHostOffset="$1"
