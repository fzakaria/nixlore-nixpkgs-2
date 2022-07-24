From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] palemoon: Further limit build cores count
Date: Sun, 24 Jul 2022 16:31:47 +0000
Message-ID: <182715.patch.5cdff167e71c@nixpkgs.nixlore.dev>
In-Reply-To: <182715@nixpkgs.nixlore.dev>
References: <182715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182715/commits/5cdff167e71c6094904ba621682be52175a9e88e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not consistent with 32. Let's try upstream's job count for releases.

(cherry picked from commit 2cc04ccafe7775b498ac9fbf33e828ec2a098059)
---
 pkgs/applications/networking/browsers/palemoon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
index f359f05c18ba..e4325267e600 100644
--- a/pkgs/applications/networking/browsers/palemoon/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon/default.nix
@@ -115,7 +115,7 @@ stdenv.mkDerivation rec {
 
     # Too many cores can lead to build flakiness
     # https://forum.palemoon.org/viewtopic.php?f=5&t=28480
-    export jobs=$(($NIX_BUILD_CORES<=32 ? $NIX_BUILD_CORES : 32))
+    export jobs=$(($NIX_BUILD_CORES<=20 ? $NIX_BUILD_CORES : 20))
     if [ -z "$enableParallelBuilding" ]; then
       jobs=1
     fi
