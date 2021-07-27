From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] stdenv: define used hook variables
Date: Tue, 27 Jul 2021 12:27:11 +0000
Message-ID: <131676.patch.18ebe2166aa5@nixpkgs.nixlore.dev>
In-Reply-To: <131676@nixpkgs.nixlore.dev>
References: <131676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131676/commits/18ebe2166aa5e7627cfad9e427c10f9a86005a2d
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh    | 8 ++++++++
 pkgs/top-level/all-packages.nix | 2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 2951813c0f71..daacd5f44f2c 100644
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cee92f8776dc..4b93c8e233ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11397,7 +11397,7 @@ with pkgs;
   #   withDocs = true;
   # };
   bashInteractive = burning-interactive-oil;
-  
+
   burning-interactive-oil = pkgs.runCommand "bash-oil" {
     passthru.shellPath = "/bin/bash";
   } ''
