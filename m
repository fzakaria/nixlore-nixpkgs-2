From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-meta.nix: fix `checkMetaRecursively` option
Date: Sat, 08 Oct 2022 19:24:42 +0000
Message-ID: <195120.patch.466fd1439fe3@nixpkgs.nixlore.dev>
In-Reply-To: <195120@nixpkgs.nixlore.dev>
References: <195120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195120/commits/466fd1439fe3cdcffd96a77eafdd1955389a2e55
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In specific cases, combining the `checkMeta` and `checkMetaRecursively`
config options would result in `error: infinite recursion encountered`

fixes #193296
---
 pkgs/stdenv/generic/check-meta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 7b06692ac8ce..9cf75ecb8c6b 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -298,7 +298,7 @@ let
     executables = listOf str;
     outputsToInstall = listOf str;
     position = str;
-    available = bool;
+    available = unspecified;
     isBuildPythonPackage = platforms;
     schedulingPriority = int;
     isFcitxEngine = bool;
