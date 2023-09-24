From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchFromGitHub: normalize the revision to be consistent with fetchgit when fetchzip is used
Date: Sun, 24 Sep 2023 15:08:32 +0000
Message-ID: <257099.patch.29b9a8f8af19@nixpkgs.nixlore.dev>
In-Reply-To: <257099@nixpkgs.nixlore.dev>
References: <257099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257099/commits/29b9a8f8af19746471a12858eaa79f6c4b1a2a6a
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index a2498700b545..b2f43946f5b9 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -46,12 +46,18 @@ let
 
   gitRepoUrl = "${baseUrl}.git";
 
+  newRev =
+    if lib.hasPrefix "refs/" rev || builtins.match "^[0-9a-f]+$" rev != null then
+      rev
+    else
+      "refs/tags/${rev}";
+
   fetcherArgs = (if useFetchGit
     then {
       inherit rev deepClone fetchSubmodules sparseCheckout; url = gitRepoUrl;
     } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
     else {
-      url = "${baseUrl}/archive/${rev}.tar.gz";
+      url = "${baseUrl}/archive/${newRev}.tar.gz";
 
       passthru = {
         inherit gitRepoUrl;
