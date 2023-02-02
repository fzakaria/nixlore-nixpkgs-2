From: "Alexey Lebedeff" <binarin@binarin.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coursera-dl: fix api version problems
Date: Thu, 02 Feb 2023 20:27:26 +0000
Message-ID: <214247.patch.87dbe78fd803@nixpkgs.nixlore.dev>
In-Reply-To: <214247@nixpkgs.nixlore.dev>
References: <214247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214247/commits/87dbe78fd8031f0c698fae58a8dfe566e3462f77
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The api was changed in November 2022, so the program no longer works -
https://github.com/coursera-dl/coursera-dl/issues/834

Doesn't look like it's maintained either, but at least there is a
patch that restores the functionality.

(cherry picked from commit fd3d2c33dab269d70564cd986d1177f83d0947d9)
---
 pkgs/applications/misc/coursera-dl/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/coursera-dl/default.nix b/pkgs/applications/misc/coursera-dl/default.nix
index 13386699ecbf..72adcb5d9983 100644
--- a/pkgs/applications/misc/coursera-dl/default.nix
+++ b/pkgs/applications/misc/coursera-dl/default.nix
@@ -38,9 +38,13 @@ in pythonPackages.buildPythonApplication rec {
 
   patches = [
     (fetchpatch {
-      url = "https://github.com/coursera-dl/coursera-dl/pull/789.patch";
+      url = "https://github.com/coursera-dl/coursera-dl/commit/c8796e567698be166cb15f54e095140c1a9b567e.patch";
       sha256 = "sha256:07ca6zdyw3ypv7yzfv2kzmjvv86h0rwzllcg0zky27qppqz917bv";
     })
+    (fetchpatch {
+      url = "https://github.com/coursera-dl/coursera-dl/commit/6c221706ba828285ca7a30a08708e63e3891b36f.patch";
+      sha256 = "sha256-/AKFvBPInSq/lsz+G0jVSl/ukVgCnt66oePAb+66AjI=";
+    })
   ];
 
   meta = with lib; {
