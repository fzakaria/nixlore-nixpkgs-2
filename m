From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracee: enable structuredAttrs to keep GO_DEBUG_FLAG in one word
Date: Sun, 13 Dec 2026 05:33:27 +0000
Message-ID: <601699.patch.c6dd316b0d35@nixpkgs.nixlore.dev>
In-Reply-To: <601699@nixpkgs.nixlore.dev>
References: <601699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601699/commits/c6dd316b0d35c15ba0d247256055bd737df68575
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracee/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tracee/package.nix b/pkgs/by-name/tr/tracee/package.nix
index 2035906f3c17..418c2b0ebead 100644
--- a/pkgs/by-name/tr/tracee/package.nix
+++ b/pkgs/by-name/tr/tracee/package.nix
@@ -21,6 +21,8 @@ buildGoModule (finalAttrs: {
   pname = "tracee";
   version = "0.23.2";
 
+  __structuredAttrs = true;
+
   # src = /home/tim/repos/tracee;
   src = fetchFromGitHub {
     owner = "aquasecurity";
@@ -63,7 +65,9 @@ buildGoModule (finalAttrs: {
   buildPhase = ''
     runHook preBuild
     mkdir -p ./dist
-    make $makeFlags ''${enableParallelBuilding:+-j$NIX_BUILD_CORES} bpf all
+    local flagsArray=()
+    concatTo flagsArray makeFlags
+    make "''${flagsArray[@]}" ''${enableParallelBuilding:+-j$NIX_BUILD_CORES} bpf all
     runHook postBuild
   '';
 
