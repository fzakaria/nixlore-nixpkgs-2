From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pfetch: enable strictDeps
Date: Sun, 13 Dec 2026 10:18:07 +0000
Message-ID: <601776.patch.81f81719434e@nixpkgs.nixlore.dev>
In-Reply-To: <601776@nixpkgs.nixlore.dev>
References: <601776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601776/commits/81f81719434e7e14d18ac396aac9a92ec50d9aae
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pfetch/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pf/pfetch/package.nix b/pkgs/by-name/pf/pfetch/package.nix
index 8a214851da80..e5988b3fb0d0 100644
--- a/pkgs/by-name/pf/pfetch/package.nix
+++ b/pkgs/by-name/pf/pfetch/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  bashNonInteractive,
   nix-update-script,
   versionCheckHook,
 }:
@@ -10,6 +11,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pfetch";
   version = "1.11.0";
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "Un1q32";
@@ -18,6 +20,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-QxHbk27A45awUqLGS/HZmOLOi0sQ1DVfwCFhyOlSCKk=";
   };
 
+  # Shebang of pfetch
+  buildInputs = [ bashNonInteractive ];
+
   dontBuild = true;
 
   installPhase = ''
